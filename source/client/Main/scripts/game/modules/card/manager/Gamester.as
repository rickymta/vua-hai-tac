package game.modules.card.manager
{
   import game.data.BindableData;
   import mx.events.PropertyChangeEvent;
   
   public class Gamester extends BindableData
   {
      
      private var _bankChip:int = 0;
      
      private var _isBanker:Boolean = false;
      
      private var _wagertimes:int = 0;
      
      private var _wager:int = 0;
      
      private var _countdown:int = 0;
      
      private var _name:String = "";
      
      private var _headID:int = 0;
      
      private var _currentState:int;
      
      private var _bankGold:int;
      
      private var _bodyID:int;
      
      private var _uuid:int;
      
      private var _cardList:Array;
      
      private var _compete:int;
      
      public function Gamester()
      {
         super();
      }
      
      public function get compete() : int
      {
         return this._compete;
      }
      
      public function set compete(param1:int) : void
      {
         this._compete = param1;
      }
      
      public function get cardList() : Array
      {
         return this._cardList;
      }
      
      public function set cardList(param1:Array) : void
      {
         this._cardList = param1;
      }
      
      public function get uuid() : int
      {
         return this._uuid;
      }
      
      public function set uuid(param1:int) : void
      {
         this._uuid = param1;
      }
      
      public function get bodyID() : int
      {
         return this._bodyID;
      }
      
      public function set bodyID(param1:int) : void
      {
         this._bodyID = param1;
      }
      
      public function get bankGold() : int
      {
         return this._bankGold;
      }
      
      private function set _1859486532bankGold(param1:int) : void
      {
         this._bankGold = param1;
      }
      
      public function get currentState() : int
      {
         return this._currentState;
      }
      
      public function set currentState(param1:int) : void
      {
         this._currentState = param1;
      }
      
      public function get headID() : int
      {
         return this._headID;
      }
      
      public function set headID(param1:int) : void
      {
         this._headID = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get countdown() : int
      {
         return this._countdown;
      }
      
      public function set countdown(param1:int) : void
      {
         this._countdown = param1;
      }
      
      public function get wager() : int
      {
         return this._wager;
      }
      
      public function set wager(param1:int) : void
      {
         this._wager = param1;
      }
      
      public function get wagertimes() : int
      {
         return this._wagertimes;
      }
      
      public function set wagertimes(param1:int) : void
      {
         this._wagertimes = param1;
      }
      
      public function get isBanker() : Boolean
      {
         return this._isBanker;
      }
      
      public function set isBanker(param1:Boolean) : void
      {
         this._isBanker = param1;
      }
      
      public function get bankChip() : int
      {
         return this._bankChip;
      }
      
      private function set _1859612504bankChip(param1:int) : void
      {
         this._bankChip = param1;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return ["bankChip","bankGold"];
      }
      
      [Bindable(event="propertyChange")]
      public function set bankChip(param1:int) : void
      {
         var _loc2_:Object = this.bankChip;
         if(_loc2_ !== param1)
         {
            this._1859612504bankChip = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bankChip",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set bankGold(param1:int) : void
      {
         var _loc2_:Object = this.bankGold;
         if(_loc2_ !== param1)
         {
            this._1859486532bankGold = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bankGold",_loc2_,param1));
            }
         }
      }
   }
}

