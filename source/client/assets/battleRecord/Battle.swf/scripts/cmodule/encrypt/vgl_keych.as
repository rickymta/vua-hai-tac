package cmodule.encrypt
{
   public function vgl_keych() : int
   {
      if(cmodule.encrypt.vglKeys.length)
      {
         return cmodule.encrypt.vglKeys.shift();
      }
      return 0;
   }
}

