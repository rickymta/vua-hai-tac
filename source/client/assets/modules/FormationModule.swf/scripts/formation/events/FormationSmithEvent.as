package formation.events
{
   import flash.events.Event;
   
   public class FormationSmithEvent extends Event
   {
      
      public static const FORMATION_SMITH:String = "FormationSmithEvent";
      
      private var _smithType:int;
      
      private var _layers:Array;
      
      public function FormationSmithEvent(param1:String, param2:int, param3:Array)
      {
         super(param1,false,false);
         this._smithType = param2;
         this._layers = param3;
      }
      
      public function get smithType() : int
      {
         return this._smithType;
      }
      
      public function get layers() : Array
      {
         return this._layers;
      }
      
      override public function clone() : Event
      {
         return new FormationSmithEvent(type,this.smithType,this.layers);
      }
      
      override public function toString() : String
      {
         return formatToString("TreasureSmithEvent","smithType","layers");
      }
   }
}

