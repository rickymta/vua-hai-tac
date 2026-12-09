package cmodule.encrypt
{
   public function vgl_keyinit(param1:int) : int
   {
      trace("vgl_keymode: " + param1);
      cmodule.encrypt.vglKeyMode = param1;
      return 0;
   }
}

