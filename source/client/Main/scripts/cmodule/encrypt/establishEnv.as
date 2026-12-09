package cmodule.encrypt
{
   public function establishEnv() : void
   {
      var ns:Namespace = null;
      try
      {
         ns = new Namespace("avmplus");
         cmodule.encrypt.gdomainClass = ns::["Domain"];
         cmodule.encrypt.gshell = true;
      }
      catch(e:*)
      {
      }
      if(!cmodule.encrypt.gdomainClass)
      {
         ns = new Namespace("flash.system");
         cmodule.encrypt.gdomainClass = ns::["ApplicationDomain"];
      }
   }
}

