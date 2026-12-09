package copy.proxy
{
   import copy.config.CopyConfig;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.copy.HeroCopyInfo;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.HeroCopy;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class HeroCopyInfoProxy extends AbstractCopyInfoProxy
   {
      
      public static const NAME:String = "HeroCopyInfoProxy";
      
      private var _coins:int = 3;
      
      private var _copyInfo:HeroCopyInfo;
      
      private var _buyCoinTimes:int;
      
      public function HeroCopyInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._copyInfo = param1 as HeroCopyInfo;
      }
      
      public function get coins() : int
      {
         return this._coins;
      }
      
      override public function get copyInfo() : Object
      {
         return this._copyInfo;
      }
      
      override public function get copyID() : int
      {
         return this._copyInfo.copyID;
      }
      
      override public function get copy() : AbstractCopy
      {
         return CopyManager.getHeroCopy(this.copyID);
      }
      
      public function get copyName() : String
      {
         return HeroCopy(this.copy).name;
      }
      
      public function get chooserProxy() : HeroCopyChooserProxy
      {
         return AppFacade.instance.retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
      }
      
      public function set buyCoinTimes(param1:int) : void
      {
         this._buyCoinTimes = param1;
      }
      
      public function get buyCoinTimes() : int
      {
         return this._buyCoinTimes;
      }
      
      override public function get progress() : Number
      {
         var _loc1_:HeroCopy = CopyManager.getHeroCopy(this.copyID);
         return int(this.getDefeatArmies().length / _loc1_.armies.length * 100);
      }
      
      override public function getDefeatArmies() : Array
      {
         return this._copyInfo.defeatArmyIDs;
      }
      
      override public function checkArmyCanAttackable(param1:int) : String
      {
         if(this._coins <= 0)
         {
            return "no_enough_fail_num";
         }
         return super.checkArmyCanAttackable(param1);
      }
      
      override public function get pass() : Boolean
      {
         return this._copyInfo.progressComplete;
      }
      
      public function getBuyCoinGold() : int
      {
         return this.buyCoinTimes * CopyConfig.ELITE_BY_COIN_GOLD_STEP_NUM + CopyConfig.ELITE_BY_COIN_GOLD_BASE_NUM;
      }
      
      public function resetCopy() : void
      {
         var _loc2_:int = 0;
         this._copyInfo.defeatArmyIDs.length = 0;
         this._coins = CopyConfig.ELITE_FAIL_NUM_MAX;
         this.buyCoinTimes = 0;
         var _loc1_:Array = this.copy.armies;
         for each(_loc2_ in _loc1_)
         {
            CopyManager.getArmy(_loc2_).borned = false;
         }
      }
      
      public function attackArmy(param1:int) : void
      {
         socket.regCallback(NetConst.RE_HEROCOPY_ATTACK,this.attackArmyComplete);
         socket.sendMessage.apply(null,[NetConst.CS_HEROCOPY_ATTACK,new SocketCallback(NetConst.RE_HEROCOPY_ATTACK,[param1])].concat(param1));
      }
      
      private function attackArmyComplete(param1:SocketDataEvent) : void
      {
         socket.removeCallback(NetConst.RE_HEROCOPY_ATTACK,this.attackArmyComplete);
         parseData(param1.callbackParames[0],param1.data);
      }
      
      override public function setData(param1:Object) : void
      {
         this._copyInfo = param1 as HeroCopyInfo;
         super.setData(param1);
      }
      
      override protected function handleAppraisal(param1:int, param2:int) : void
      {
         if(!checkWinByAppraisal(param1))
         {
            --this._coins;
         }
         else
         {
            HeroCopyInfo(getData()).defeatArmy(param2,param1);
         }
      }
      
      override protected function startBattle(param1:String, param2:int, param3:Boolean = false) : void
      {
         super.startBattle(param1,param2,true);
      }
      
      public function addCoin(param1:Boolean = false) : void
      {
         var _loc2_:int = this.buyCoinTimes * CopyConfig.ELITE_BY_COIN_GOLD_STEP_NUM + CopyConfig.ELITE_BY_COIN_GOLD_BASE_NUM;
         if(MainData.getInstance().userData.gold_num < _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.51"),
               "textFormat":TextFormatLib.greenbig_12px
            });
            return;
         }
         socket.regCallback(NetConst.RE_HEROCOPY_BYCOIN,this.addComplete);
         socket.sendMessage(NetConst.CS_HEROCOPY_BYCOIN,new SocketCallback(NetConst.RE_HEROCOPY_BYCOIN),this.chooserProxy.currentHeroCopyID);
      }
      
      private function addComplete(param1:SocketDataEvent) : void
      {
         ++this.buyCoinTimes;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
         ++this._coins;
         sendNotification(NoticeConst.HEROCOPY_BY_COIN);
      }
      
      public function get defeatAndppearArmies() : Array
      {
         var filterfun:Function = null;
         filterfun = function(param1:*, param2:int, param3:Array):Boolean
         {
            var element:* = param1;
            var index:int = param2;
            var arr:Array = param3;
            try
            {
               return Boolean(CopyManager.getCopyTeam(element));
            }
            catch(err:Error)
            {
               return !CopyManager.getArmy(element).disappearedAfterDefeat;
            }
         };
         var arr:Array = this.getDefeatArmies().slice();
         return arr.filter(filterfun);
      }
      
      public function enterCopy(param1:int) : void
      {
         currentCopyID = param1;
         sendEnterMsg();
      }
      
      override protected function get _copy() : AbstractCopy
      {
         return CopyManager.getHeroCopy(currentCopyID) as HeroCopy;
      }
      
      override protected function get reEnterCopyMsg() : String
      {
         return NetConst.RE_HEROCOPY_ENTER;
      }
      
      override protected function get csEnterCopyMsg() : String
      {
         return NetConst.CS_HEROCOPY_ENTER;
      }
      
      override protected function get gameScene() : int
      {
         return GameScene.HEROCOPY;
      }
      
      override protected function get closeModuleName() : String
      {
         return ModuleName.COPY_HeroChooseCopyWindow;
      }
      
      override protected function switchScene(param1:Object = null, param2:SocketDataEvent = null) : void
      {
         var _loc3_:HeroCopyInfoProxy = facade.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
         var _loc4_:Object = {};
         _loc4_.copy_id = currentCopyID;
         _loc4_.prized_num = 0;
         _loc4_.raid_times = 0;
         _loc4_.score = 0;
         _loc4_.status = 0;
         _loc4_.uid = 0;
         _loc4_.va_copy_info = {};
         _loc4_.va_copy_info.defeat_id_times = [];
         _loc4_.va_copy_info.id_appraisal = [];
         _loc4_.va_copy_info.prize_ids = [];
         _loc4_.va_copy_info.progress = [];
         _loc4_.va_copy_info.rpEnemies = [];
         var _loc5_:Object = {"copyInfo":_loc4_};
         var _loc6_:HeroCopyInfo = new HeroCopyInfo(_loc5_);
         _loc3_.setData(_loc6_);
         _loc3_.resetCopy();
         super.switchScene();
      }
      
      override protected function onLoadAssetsComplete() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_LEAVE,new SocketCallback(NetConst.NO_NEED_RESPONSE));
         super.onLoadAssetsComplete();
      }
   }
}

