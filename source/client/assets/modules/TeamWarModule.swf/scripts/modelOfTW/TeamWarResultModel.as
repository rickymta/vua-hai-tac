package modelOfTW
{
   public class TeamWarResultModel
   {
      
      private var _data:Object;
      
      private var _gainItem:Array;
      
      private var _experience:uint = 0;
      
      private var _exp:uint = 0;
      
      private var _prestige:uint = 0;
      
      private var _contribute:uint = 0;
      
      public function TeamWarResultModel()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         this._gainItem = [];
         if(param1 != null)
         {
            if(param1.hasOwnProperty("equip") && Boolean(param1.equip.hasOwnProperty("item")))
            {
               this._gainItem = param1.equip.item as Array;
            }
            if(param1.hasOwnProperty("experience"))
            {
               this._experience = param1.experience;
            }
            if(param1.hasOwnProperty("exp"))
            {
               this._exp = param1.exp;
            }
            if(param1.hasOwnProperty("prestige"))
            {
               this._prestige = param1.prestige;
            }
            if(param1.hasOwnProperty("contribute"))
            {
               this._contribute = param1.contribute;
            }
         }
      }
      
      public function get gainItem() : Array
      {
         return this._gainItem;
      }
      
      public function get experience() : uint
      {
         return this._experience;
      }
      
      public function get contribute() : uint
      {
         return this._contribute;
      }
      
      public function get prestige() : uint
      {
         return this._prestige;
      }
      
      public function get exp() : uint
      {
         return this._exp;
      }
   }
}

