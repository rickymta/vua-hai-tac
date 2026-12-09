package cmodule.encrypt
{
   public function regPreStaticInit(param1:Function) : void
   {
      if(!cmodule.encrypt.gpreStaticInits)
      {
         cmodule.encrypt.gpreStaticInits = [];
      }
      cmodule.encrypt.gpreStaticInits.push(param1);
   }
}

