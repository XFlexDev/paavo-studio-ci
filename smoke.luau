local AssetService = game:GetService("AssetService")
local mesh = AssetService:CreateEditableMesh()
assert(mesh, "EditableMesh unavailable")
local a = mesh:AddVertex(Vector3.new(0,0,0))
local b = mesh:AddVertex(Vector3.new(1,0,0))
local c = mesh:AddVertex(Vector3.new(0,1,0))
mesh:AddTriangle(a,b,c)
assert(#mesh:GetFaces()==1,"mesh failed")
local image = AssetService:CreateEditableImage({Size=Vector2.new(4,4)})
assert(image,"EditableImage unavailable")
local buf=buffer.create(4*4*4)
for i=0,15 do
 buffer.writeu8(buf,i*4,160)
 buffer.writeu8(buf,i*4+1,100)
 buffer.writeu8(buf,i*4+2,50)
 buffer.writeu8(buf,i*4+3,255)
end
image:WritePixelsBuffer(Vector2.zero,image.Size,buf)
local part=AssetService:CreateMeshPartAsync(Content.fromObject(mesh))
part.TextureContent=Content.fromObject(image)
part.Anchored=true
part.Parent=workspace
print("STUDIO_SMOKE_PASS")
