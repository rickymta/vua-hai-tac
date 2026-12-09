package copy.proxy
{
   import copy.config.CopyConfig;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.copy.EliteCopyInfo;
   import game.data.user.UserData;
   import game.items.framework.items.ItemFactory;
   import game.modules.formation.commands.CommandsType;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.EliteCopy;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class EliteCopyInfoProxy extends AbstractCopyInfoProxy
   {
      
      public static const NAME:String = "EliteCopyInfoProxy";
      
      private var _coins:int;
      
      private var _copyInfo:EliteCopyInfo;
      
      public function EliteCopyInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._copyInfo = param1 as EliteCopyInfo;
      }
      
      public function get coins() : int
      {
         return this._coins;
      }
      
      override public function get copyInfo() : Object
      {
         return this._copyInfo;
      }
      
      override public function setData(param1:Object) : void
      {
         this._copyInfo = param1 as EliteCopyInfo;
         super.setData(param1);
      }
      
      public function resetCopy() : void
      {
         var _loc2_:int = 0;
         var _loc3_:EliteCopyChooserProxy = null;
         this._copyInfo.defeatArmyIDs.length = 0;
         this._coins = CopyConfig.ELITE_FAIL_NUM_MAX;
         var _loc1_:Array = this.copy.armies;
         for each(_loc2_ in _loc1_)
         {
            CopyManager.getArmy(_loc2_).borned = false;
         }
         _loc3_ = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         _loc3_.buyCoinTimes = 0;
      }
      
      public function rechallenge() : void
      {
         socket.regCallback(NetConst.RE_ELITECOPY_RESTARTELITECOPY,this.onRechallenge);
         socket.sendMessage(NetConst.CS_ELITECOPY_RESTARTELITECOPY,new SocketCallback(NetConst.RE_ELITECOPY_RESTARTELITECOPY),this.copyID);
      }
      
      private function onRechallenge(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            this.resetCopy();
            sendNotification(NoticeConst.ELITECOPY_RESET);
         }
      }
      
      override public function getDefeatArmies() : Array
      {
         return this._copyInfo.defeatArmyIDs;
      }
      
      override public function get buriedCopyOpen() : Boolean
      {
         return false;
      }
      
      override public function get copyID() : int
      {
         return this._copyInfo.copyID;
      }
      
      override public function get copy() : AbstractCopy
      {
         return this._copyInfo.copy as EliteCopy;
      }
      
      override public function get progress() : Number
      {
         var _loc1_:EliteCopy = CopyManager.getEliteCopy(this.copyID);
         return int(this.getDefeatArmies().length / _loc1_.armies.length * 100);
      }
      
      override public function checkArmyCanAttackable(param1:int) : String
      {
         if(this._coins <= 0)
         {
            return "no_enough_fail_num";
         }
         return super.checkArmyCanAttackable(param1);
      }
      
      public function attackArmy(param1:int) : void
      {
         socket.regCallback(NetConst.RE_ELITE_COPY_ATTACK,this.attackArmyComplete);
         socket.sendMessage.apply(null,[NetConst.CS_ELITE_COPY_ATTACK,new SocketCallback(NetConst.RE_ELITE_COPY_ATTACK,[param1])].concat(param1));
      }
      
      private function attackArmyComplete(param1:SocketDataEvent) : void
      {
         socket.removeCallback(NetConst.RE_ELITE_COPY_ATTACK,this.attackArmyComplete);
         parseData(param1.callbackParames[0],param1.data);
      }
      
      override protected function handleReward(param1:Object) : void
      {
         var _loc3_:Vector.<GridItem> = null;
         var _loc4_:String = null;
         var _loc5_:GridItem = null;
         var _loc6_:UserData = null;
         if(!hasReward(param1))
         {
            return;
         }
         sendNotification(NoticeConst.ELITE_COPY_PASS,param1.item);
         if(Boolean(param1) && Boolean(MainData.getInstance().bagData.available))
         {
            _loc3_ = Vector.<GridItem>([]);
            for(_loc4_ in param1.bag)
            {
               _loc5_ = new GridItem(int(_loc4_),ItemFactory.creatItem(param1.bag[_loc4_]));
               _loc3_.push(_loc5_);
               MainData.getInstance().bagData.setGridItems(_loc3_);
            }
         }
         var _loc2_:EliteCopy = this.copy as EliteCopy;
         if(MainData.getInstance().userData.available)
         {
            _loc6_ = MainData.getInstance().userData;
            _loc6_.belly_num += _loc2_.awardBeLi;
            _loc6_.prestige_num += _loc2_.prestige;
            _loc6_.experience_num += _loc2_.awardExperience;
            if(MainData.getInstance().astrolabeData.available)
            {
               MainData.getInstance().astrolabeData.stone = MainData.getInstance().astrolabeData.stone + _loc2_.gold;
            }
         }
      }
      
      override protected function handleAppraisal(param1:int, param2:int) : void
      {
         if(!checkWinByAppraisal(param1))
         {
            --this._coins;
         }
         else
         {
            EliteCopyInfo(getData()).defeatArmy(param2,param1);
         }
      }
      
      public function addCoin(param1:Boolean = false) : void
      {
         var _loc2_:EliteCopyChooserProxy = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         var _loc3_:int = _loc2_.buyCoinTimes * CopyConfig.ELITE_BY_COIN_GOLD_STEP_NUM + CopyConfig.ELITE_BY_COIN_GOLD_BASE_NUM;
         if(MainData.getInstance().userData.gold_num < _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.51"),
               "textFormat":TextFormatLib.greenbig_12px
            });
            return;
         }
         socket.regCallback(NetConst.RE_ELITECOPY_BYCOIN,this.addComplete);
         socket.sendMessage(NetConst.CS_ELITECOPY_BYCOIN,new SocketCallback(NetConst.RE_ELITECOPY_BYCOIN,[param1]));
      }
      
      private function addComplete(param1:SocketDataEvent) : void
      {
         var _loc2_:EliteCopyChooserProxy = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         ++_loc2_.buyCoinTimes;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
         ++this._coins;
         var _loc3_:Boolean = Boolean(param1.callbackParames[0]);
         if(_loc3_)
         {
            sendNotification(NoticeConst.BUY_FAILTIME_AND_ATTACK,null,CommandsType.COPY_FORMATION);
         }
         else
         {
            sendNotification(NoticeConst.ELITECOPY_BY_COIN);
         }
      }
      
      override protected function startBattle(param1:String, param2:int, param3:Boolean = false) : void
      {
         super.startBattle(param1,param2,true);
      }
      
      override public function get currentCopyID() : int
      {
         var _loc1_:EliteCopyChooserProxy = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         return _loc1_.currentEliteCopyID;
      }
      
      override protected function get reEnterCopyMsg() : String
      {
         return NetConst.RE_ELITECOPY_ENTER;
      }
      
      override protected function get csEnterCopyMsg() : String
      {
         return NetConst.CS_ELITECOPY_ENTER;
      }
      
      override protected function get gameScene() : int
      {
         return GameScene.ELITECOPY;
      }
      
      override protected function get closeModuleName() : String
      {
         return ModuleName.COPY_EliteChooseCopyWindow;
      }
      
      override public function sendEnterMsg() : void
      {
         var _loc1_:EliteCopyChooserProxy = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
         if(_loc1_.attackNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.25"),
               "textFormat":TextFormatLib.greenbig_12px
            });
            return;
         }
         super.sendEnterMsg();
      }
      
      override protected function switchScene(param1:Object = null, param2:SocketDataEvent = null) : void
      {
         var _loc3_:EliteCopyInfoProxy = facade.retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
         var _loc4_:Object = {};
         _loc4_.copy_id = this.currentCopyID;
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
         var _loc6_:EliteCopyInfo = new EliteCopyInfo(_loc5_);
         _loc3_.setData(_loc6_);
         _loc3_.resetCopy();
         super.switchScene();
      }
   }
}

