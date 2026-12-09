package game.manager
{
   import game.clientTrace;
   
   public class LoggerManager
   {
      
      private static var _instance:LoggerManager;
      
      public static var isRun:Boolean = true;
      
      private static var refCount:int = 0;
      
      private static var defaultToStringExcludes:Array = ["password","credentials"];
      
      private var outputFun:Function = clientTrace;
      
      public function LoggerManager()
      {
         super();
      }
      
      public static function instance() : LoggerManager
      {
         if(!_instance)
         {
            _instance = new LoggerManager();
         }
         return _instance;
      }
      
      public function error(param1:String) : void
      {
         if(!isRun)
         {
            return;
         }
         this.outputFun(param1);
      }
      
      public function info(param1:String) : void
      {
         if(!isRun)
         {
            return;
         }
         this.outputFun(param1);
      }
      
      public function fatal(param1:String) : void
      {
         if(!isRun)
         {
            return;
         }
         this.outputFun(param1);
      }
      
      public function debug(param1:String) : void
      {
         if(!isRun)
         {
            return;
         }
         this.outputFun(param1);
      }
   }
}

