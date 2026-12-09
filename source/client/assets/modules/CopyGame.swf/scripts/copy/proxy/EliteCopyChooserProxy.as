package copy.proxy
{
   import copy.config.CopyConfig;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.user.UserData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.EliteCopy;
   import game.xmlParsers.user.VIPManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class EliteCopyChooserProxy extends Proxy
   {
      
      public static const NAME:String = "EliteCopyChooserProxy";
      
      private var _currentEliteCopyID:int;
      
      private var _seeCopyArr:Array = [];
      
      private var _passedArr:Array = [];
      
      private var _maxCoins:int;
      
      private var _buyCoinTimes:int;
      
      public function EliteCopyChooserProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function enterEliteCopy() : void
      {
      }
      
      public function get currentEliteCopyID() : int
      {
         return this._currentEliteCopyID;
      }
      
      public function set currentEliteCopyID(param1:int) : void
      {
         this._currentEliteCopyID = param1;
      }
      
      public function getCurrentEliteCopy() : EliteCopy
      {
         return CopyManager.getEliteCopy(this._currentEliteCopyID) as EliteCopy;
      }
      
      public function get progress() : int
      {
         return data.progress;
      }
      
      public function get attackNum() : int
      {
         return data.challenge_times;
      }
      
      public function get enterCopyArr() : Array
      {
         var _loc1_:Array = EliteCopy.getCanEnterListByProgress(this.progress);
         _loc1_.sort(16);
         return _loc1_;
      }
      
      public function get canGoldPassCopy() : Array
      {
         return this._passedArr;
      }
      
      public function set buyCoinTimes(param1:int) : void
      {
         this._buyCoinTimes = param1;
      }
      
      public function get buyCoinTimes() : int
      {
         return this._buyCoinTimes;
      }
      
      public function get maxCoins() : int
      {
         return this._maxCoins;
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:Object = null;
         super.setData(param1);
         this._seeCopyArr.length = 0;
         this._passedArr.length = 0;
         this._maxCoins = param1.maxCoins;
         this._buyCoinTimes = param1.buy_coin_times;
         var _loc2_:Object = param1.va_copy_info;
         for each(_loc3_ in _loc2_)
         {
            this._seeCopyArr.push(_loc3_.copy_id);
            if(_loc3_.is_end)
            {
               this._passedArr.push(_loc3_.copy_id);
            }
         }
         this._currentEliteCopyID = this.progress;
         MainData.getInstance().exitTipsData.eliteCount = param1.challenge_times;
      }
      
      public function canEnter(param1:int) : Boolean
      {
         return this.enterCopyArr.indexOf(param1) != -1;
      }
      
      public function get canSeeArr() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:EliteCopy = null;
         var _loc4_:Object = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._seeCopyArr)
         {
            _loc3_ = EliteCopy(CopyManager.getEliteCopy(_loc2_));
            _loc4_ = {};
            _loc4_.groupId = _loc2_;
            _loc4_.iconUrl = UrlManager.getEliteCopyThum(_loc3_.thum);
            _loc4_.name = _loc3_.name;
            _loc4_.level = _loc3_.level;
            _loc4_.desc = _loc3_.info;
            _loc4_.condition = this.getCopyCondition(_loc3_.prevCopyID);
            _loc1_.push(_loc4_);
         }
         _loc1_.sortOn("groupId",16);
         return _loc1_;
      }
      
      private function getCopyCondition(param1:int) : String
      {
         if(param1)
         {
            return CopyManager.getEliteCopy(param1).name;
         }
         return "";
      }
      
      public function passByGold() : void
      {
         var _loc1_:BabelTimeSocket = BabelTimeSocket.getInstance();
         _loc1_.regCallback(NetConst.RE_ELITE_COPY_GOLD_PASS,this.passByGoldComplete);
         _loc1_.sendMessage(NetConst.CS_ELITE_COPY_GOLD_PASS,new SocketCallback(NetConst.RE_ELITE_COPY_GOLD_PASS),this.currentEliteCopyID);
      }
      
      private function passByGoldComplete(param1:SocketDataEvent) : void
      {
         var _loc7_:Vector.<GridItem> = null;
         var _loc8_:String = null;
         var _loc9_:GridItem = null;
         var _loc10_:UserData = null;
         var _loc11_:Item = null;
         var _loc2_:Object = param1.data;
         var _loc3_:Object = _loc2_.bag;
         if(MainData.getInstance().bagData.available)
         {
            _loc7_ = Vector.<GridItem>([]);
            for(_loc8_ in _loc3_)
            {
               _loc9_ = new GridItem(int(_loc8_),ItemFactory.creatItem(_loc3_[_loc8_]));
               _loc7_.push(_loc9_);
               MainData.getInstance().bagData.setGridItems(_loc7_);
            }
         }
         --data.challenge_times;
         MainData.getInstance().exitTipsData.eliteCount = data.challenge_times;
         var _loc4_:* = {};
         var _loc5_:EliteCopy = this.getCurrentEliteCopy();
         _loc4_.awards = _loc5_.awards;
         if(MainData.getInstance().userData.available)
         {
            _loc10_ = MainData.getInstance().userData;
            _loc10_.belly_num += _loc5_.awardBeLi;
            _loc10_.prestige_num += _loc5_.prestige;
            _loc10_.experience_num += _loc5_.awardExperience;
            if(MainData.getInstance().astrolabeData.available)
            {
               MainData.getInstance().astrolabeData.stone = MainData.getInstance().astrolabeData.stone + _loc5_.starStone;
            }
         }
         var _loc6_:Array = [];
         for(_loc8_ in _loc3_)
         {
            _loc11_ = ItemFactory.creatItem(_loc3_[_loc8_],false,false);
            _loc6_.push(_loc11_);
         }
         _loc4_.items = _loc6_;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.getGoldPassCost();
         sendNotification(NoticeConst.ELITE_GOLD_PASS,_loc4_);
      }
      
      public function getBuyCoinGold() : int
      {
         return this.buyCoinTimes * CopyConfig.ELITE_BY_COIN_GOLD_STEP_NUM + CopyConfig.ELITE_BY_COIN_GOLD_BASE_NUM;
      }
      
      public function getGoldPassCost() : int
      {
         return VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getEliteCopyPassGold();
      }
   }
}

