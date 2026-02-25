if (cresceu_planta == false)
{
	instance_create_layer(x,427,"colisao",obj_planta)
	instance_create_depth(49,224,3,obj_plantadura)
	instance_create_depth(18,176,3,obj_plantadura)
	instance_create_depth(49,144,3,obj_plantadura)
	cresceu_planta = true
}

