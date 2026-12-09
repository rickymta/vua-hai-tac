package formation.events
{
   import flash.events.Event;
   
   public class FormationReplaceEvent extends Event
   {
      
      public static const FORMATION_SMITH_REPLACE:String = "FormationSmithReplace";
      
      private var _replaceLayer:Array;
      
      public function FormationReplaceEvent(param1:String, param2:Array)
      {
         super(param1,false,false);
         this._replaceLayer = param2;
      }
      
      override public function clone() : Event
      {
         return new FormationReplaceEvent(type,this.replaceLayer);
      }
      
      override public function toString() : String
      {
         return formatToString("TreasureReplaceEvent","replaceLayer");
      }
      
      public function get replaceLayer() : Array
      {
         return this._replaceLayer;
      }
   }
}

