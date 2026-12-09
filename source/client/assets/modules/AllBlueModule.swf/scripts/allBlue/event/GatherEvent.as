package allBlue.event
{
   import flash.events.Event;
   
   public class GatherEvent extends Event
   {
      
      public static const GATHER:String = "GatherMaterial";
      
      private var _materialId:int;
      
      private var _collectType:Boolean;
      
      private var _collectGrade:int;
      
      public function GatherEvent(param1:String, param2:int, param3:Boolean, param4:int)
      {
         super(param1,false,false);
         this._materialId = param2;
         this._collectType = param3;
         this._collectGrade = param4;
      }
      
      public function get materialId() : int
      {
         return this._materialId;
      }
      
      public function get collectType() : Boolean
      {
         return this._collectType;
      }
      
      public function get collectGrade() : int
      {
         return this._collectGrade;
      }
   }
}

