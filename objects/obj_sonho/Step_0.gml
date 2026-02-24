if (global.sonho == true)
{
image_alpha = clamp(image_alpha + 0.01, 0, 1);
}
else
{
    image_alpha = clamp(image_alpha - 0.05, 0, 1);
}
if (image_alpha == 0)
{
instance_destroy()
}