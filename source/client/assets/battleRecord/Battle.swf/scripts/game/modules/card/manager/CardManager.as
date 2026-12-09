package game.modules.card.manager
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.XmlManager;
   
   public class CardManager
   {
      
      private static var xml:XML;
      
      private static var _cardManager:CardManager = null;
      
      private var userBody:Array = [5,2,1,4,6,3];
      
      private var userHead:Array = [11001,11002,11003,11004,11005,11006];
      
      public var withdraw_island_val:int;
      
      public var withdraw_gold:int;
      
      public var max_withdraw_island_val:int;
      
      public var max_withdraw_gold:int;
      
      public var played:int = 80;
      
      public var myself:Gamester;
      
      public var opponent:Gamester;
      
      private var _frostGold:int;
      
      private var _frostChip:int;
      
      private var _frostTime:Number;
      
      private var timer:Timer;
      
      private var _commoncard:Array;
      
      private var _unbindChip:int;
      
      public var cangetreward:Boolean;
      
      public function CardManager(param1:Singleton)
      {
         super();
         xml = XmlManager.cardXML.card_config[0];
         this.myself = new Gamester();
         this.myself.headID = MainData.getInstance().groupData.roleModle.htid;
         this.myself.name = MainData.getInstance().groupData.roleModle.name;
         this.myself.bodyID = this.userBody[this.userHead.indexOf(int(this.myself.headID))];
         this.opponent = new Gamester();
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      public static function getInstance() : CardManager
      {
         return _cardManager = _cardManager || new CardManager(new Singleton());
      }
      
      public static function getName(param1:String, param2:String) : String
      {
         var xml:XML = null;
         var uuid:String = param1;
         var sex:String = param2;
         xml = XmlManager.cardName.card_name.(@id == int(uuid))[0];
         if(sex == "1")
         {
            return xml.@maleName;
         }
         return xml.@femaleName;
      }
      
      public function get unbindChip() : int
      {
         return this._unbindChip;
      }
      
      public function set unbindChip(param1:int) : void
      {
         this._unbindChip = param1;
      }
      
      public function get commonCard() : Array
      {
         return this._commoncard;
      }
      
      public function set commonCard(param1:Array) : void
      {
         this._commoncard = param1;
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         --this._frostTime;
         if(this._frostTime < 0)
         {
            this.timer.reset();
            CardManager.getInstance().myself.bankChip = CardManager.getInstance().myself.bankChip + CardManager.getInstance().frostChip;
            CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold + CardManager.getInstance().frostGold;
            CardManager.getInstance().frostGold = 0;
            CardManager.getInstance().frostChip = 0;
         }
      }
      
      public function get frostTime() : Number
      {
         return this._frostTime;
      }
      
      public function set frostTime(param1:Number) : void
      {
         this._frostTime = param1;
         if(param1 > 0)
         {
            this.timer.reset();
            this.timer.start();
         }
      }
      
      public function get frostChip() : int
      {
         return this._frostChip;
      }
      
      public function set frostChip(param1:int) : void
      {
         this._frostChip = param1;
      }
      
      public function get frostGold() : int
      {
         return this._frostGold;
      }
      
      public function set frostGold(param1:int) : void
      {
         this._frostGold = param1;
      }
      
      public function getMaxPlay() : int
      {
         return int(xml.@maxplay);
      }
      
      public function getMatchtime() : int
      {
         return int(xml.@matchtime);
      }
      
      public function getExchange() : Array
      {
         var _loc6_:Array = null;
         var _loc1_:String = xml.@exchange;
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = String(_loc2_[_loc5_]).split("|");
            _loc4_.push([int(_loc6_[0]),int(_loc6_[1])]);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function getChiptime() : int
      {
         return int(xml.@chiptime);
      }
      
      public function getAnte() : int
      {
         return int(xml.@ante);
      }
      
      public function getMinraise() : int
      {
         return int(xml.@minraise);
      }
      
      public function getMaxraise() : int
      {
         return int(xml.@maxraise);
      }
      
      public function getWager() : int
      {
         return int(xml.@wager);
      }
      
      public function getRaisevalue() : Array
      {
         return String(xml.@raisevalue).split("|");
      }
      
      public function getWagertimes() : int
      {
         return int(xml.@wagertimes);
      }
      
      public function getRaisetimes() : int
      {
         return int(xml.@raisetimes);
      }
      
      public function getGoldtime() : int
      {
         return int(xml.@goldtime);
      }
      
      public function getAddtime() : int
      {
         return int(xml.@addtime);
      }
      
      public function getGold() : Array
      {
         return String(xml.@gold).split("|");
      }
      
      public function getFormationtime() : int
      {
         return int(xml.@formationtime);
      }
      
      public function getPreparetime() : int
      {
         return int(xml.@preparetime);
      }
      
      public function getBankGold() : Array
      {
         return xml.@bankgold.toString().split("|");
      }
      
      public function getBankChip() : Array
      {
         return xml.@bankchip.toString().split("|");
      }
      
      public function getHtidByCid(param1:Array) : Array
      {
         var _loc5_:XML = null;
         var _loc2_:Array = [];
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = HeroDataUtil.getCardHeroByCardId(param1[_loc4_]);
            _loc2_[_loc4_] = int(_loc5_.@htid);
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function minUnitGold() : int
      {
         var _loc1_:Array = xml.@minUnit.toString().split("|");
         return int(_loc1_[0]);
      }
      
      public function minUnitChip() : int
      {
         var _loc1_:Array = xml.@minUnit.toString().split("|");
         return int(_loc1_[1]);
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
