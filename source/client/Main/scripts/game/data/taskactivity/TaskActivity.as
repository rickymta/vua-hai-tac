package game.data.taskactivity
{
   import game.Environment;
   import util.time.TimeManager;
   
   public class TaskActivity
   {
      
      private var xml:XML;
      
      public var id:int;
      
      public var startTime:Date;
      
      public var endTime:Date;
      
      public var showTime:Date;
      
      public var tasks:Array;
      
      public var instructions:String;
      
      public var tasksTimes:Array;
      
      public function TaskActivity(param1:XML)
      {
         super();
         this.xml = param1;
         this.id = int(this.xml.@id);
         this.tasks = String(this.xml.@tasks).split(",");
         this.tasksTimes = String(this.xml.@tasks_times).split(",");
         this.instructions = String(this.xml.@instructions);
         this.startTime = this.getDate(String(this.xml.@starttime));
         this.endTime = this.getDate(String(this.xml.@endtime));
         this.showTime = this.getDate(String(this.xml.@showtime));
      }
      
      private function getDate(param1:String) : Date
      {
         return new Date(param1.slice(0,4),int(param1.slice(4,6)) - 1,param1.slice(6,8),param1.slice(8,10),param1.slice(10,12),param1.slice(12,14));
      }
      
      public function isActive() : Boolean
      {
         var _loc1_:Array = String(Environment.loadingParams.openDateTime).split("-");
         var _loc2_:int = parseInt(_loc1_[0]);
         var _loc3_:int = parseInt(_loc1_[1]) - 1;
         var _loc4_:int = parseInt(_loc1_[2]);
         var _loc5_:int = parseInt(_loc1_[3]);
         var _loc6_:int = parseInt(_loc1_[4]);
         var _loc7_:int = parseInt(_loc1_[5]);
         var _loc8_:Date = new Date(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
         var _loc9_:Date = new Date(TimeManager.getInstance().getTime());
         if(_loc8_.time < this.showTime.time)
         {
            if(this.startTime.time < _loc9_.time && this.endTime.time > _loc9_.time)
            {
               return true;
            }
            return false;
         }
         return false;
      }
   }
}

