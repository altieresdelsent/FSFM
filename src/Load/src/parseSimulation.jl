using CodecZlib
function parseSimulation(data::Array{UInt8,1})
	buffer = IOBuffer(length(data))
	write(buffer,data)
	seekstart(buffer)

	a = read(buffer,Int32)
	b = read(buffer,Int32)
	c = read(buffer,Int32)
	blocks = Int32(c / 100)

	heads = Array{Array{Float32,3}}(undef, blocks)
	bodys = Array{Array{Float16,3}}(undef, blocks)


	for i = 1 : blocks
		n = read(buffer,Int32)
		compressedLog = readbytes(buffer,n)
		finalLog = transcode(ZlibDecompressor, compressedLog)

		finalBuffer = IOBuffer(length(finalLog))
		write(finalBuffer,finalLog)
		seekstart(finalBuffer)

		head = Array{Float32}(undef, 4, b, 1)
		read!(finalBuffer,head)
		heads[i] = head


		body = Array{Float16}(undef, 4, b, 99)
		read!(finalBuffer,body)
		bodys[i] = body

	end
	return (heads,bodys)
end
