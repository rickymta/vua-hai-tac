package game.modules.battle.proxy
{
   import flash.display.BitmapData;
   import flash.utils.ByteArray;
   import game.clientTrace;
   import game.core.scene.GameScene;
   import game.data.*;
   import game.data.battle.BattleLoadSourceAnalyzer;
   import game.data.battle.BattleModuleParams;
   import game.data.battle.BattleStringRequetDataOfCard;
   import game.data.battle.TeamWarModuleParams;
   import game.manager.XmlManager;
   import game.modules.battle.BattleConst;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Base64Coder;
   import util.DisplayHelper;
   import util.Globalization;
   
   public final class BattleRecordPlayProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.battle.proxy.BattleRecordPlayProxy";
      
      public var dic:Object = new Object();
      
      public var battleBackGroud:BitmapData;
      
      private var _battleSourcePraser:BattleLoadSourceAnalyzer;
      
      private var _dataLoader:DataLoader;
      
      private var _cardBattleDic:Object = new Object();
      
      private var _battleDataParams:BattleModuleParams;
      
      private var _urlCallBack:Function;
      
      private var _loadStartTime:Date;
      
      private var _loadEndTime:Date;
      
      private const NINEGRID:String = "nineGrid";
      
      private const TEAMWAR:String = "teamWar";
      
      private const TEAMWAR_SINGLE:String = "TEAMWAR_SINGLE";
      
      private const JUSTREAD:String = "JUSTREAD";
      
      public function BattleRecordPlayProxy()
      {
         super(NAME);
      }
      
      public function requestBattleURL(param1:uint, param2:Function) : void
      {
         this._urlCallBack = param2;
         if(BabelTimeSocket.getInstance().connected())
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_URL,new SocketCallback(NetConst.CS_GET_BATTLE_URL,[param1]),param1);
         }
      }
      
      public function requestCardBattleString(param1:BattleStringRequetDataOfCard) : void
      {
         var _loc2_:String = param1.serverid + "_" + param1.id;
         if(this._cardBattleDic[_loc2_] != null && this._cardBattleDic[_loc2_] != "")
         {
            this.handleCardBattleData(this._cardBattleDic[_loc2_] as String,param1);
            return;
         }
         if(BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).connected())
         {
            if(!BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).hasCallback(NetConst.CS_GET_BATTLE_STRING_RECORD))
            {
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,this.handleCardBattleResult);
            }
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,[param1]),param1.id,param1.serverid);
         }
      }
      
      private function handleCardBattleResult(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleStringRequetDataOfCard = param1.callbackParames[0] as BattleStringRequetDataOfCard;
         this._cardBattleDic[_loc2_.serverid + "_" + _loc2_.id] = param1.data;
         this.handleCardBattleData(param1.data as String,_loc2_);
      }
      
      private function handleCardBattleData(param1:String, param2:BattleStringRequetDataOfCard) : void
      {
         var battlePara:BattleModuleParams = null;
         var xml:XML = null;
         var BattleString:String = param1;
         var data:BattleStringRequetDataOfCard = param2;
         battlePara = new BattleModuleParams();
         battlePara.battleString = BattleString;
         battlePara.serverid = data.serverid;
         battlePara.selfLeaderName = data.selfLeaderName;
         battlePara.armyLeaderName = data.armyLeaderName;
         xml = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
         if(xml.@canJumpAnimation == "1")
         {
            battlePara.isRecord = true;
         }
         if(data.showJumpBattleButton == true)
         {
            battlePara.isChallenged = true;
            AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
         }
      }
      
      public function requestBattleString(param1:String, param2:Boolean = false) : void
      {
         if(this.dic[param1] != null && this.dic[param1] != "")
         {
            this.handleBattleData(this.dic[param1],this.NINEGRID,param1,param2);
            return;
         }
         if(param1 != "")
         {
            if(BabelTimeSocket.getInstance().connected())
            {
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,[param1,this.NINEGRID,param2]),param1);
            }
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("battle.56"));
         }
      }
      
      public function requestTeamWarString(param1:String) : void
      {
         if(this.dic[param1] != null && this.dic[param1] != "")
         {
            this.handleBattleData(this.dic[param1],this.TEAMWAR_SINGLE,param1,false);
            return;
         }
         if(BabelTimeSocket.getInstance().connected())
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,[param1,this.TEAMWAR_SINGLE,false]),param1);
         }
      }
      
      public function requestBattleStringNotToBattle(param1:String, param2:Boolean = false) : void
      {
         if(this.dic[param1] != null && this.dic[param1] != "")
         {
            this.handleBattleData(this.dic[param1],this.JUSTREAD,param1,param2);
            return;
         }
         if(param1 != "")
         {
            if(BabelTimeSocket.getInstance().connected())
            {
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,[param1,this.JUSTREAD,param2]),param1);
            }
            return;
         }
         Config.clientDebug && PopUpCenter.alertWin(Globalization.getString("bug message: battle id is 0"));
         throw new Error("error code bug message: battle id is 0::bug id : 2012-12-15 18:15:30");
      }
      
      public function requestTeamWarListString(param1:String) : void
      {
         if(this.dic[param1] != null && this.dic[param1] != "")
         {
            this.handleBattleData(this.dic[param1],this.TEAMWAR,param1,false);
            return;
         }
         if(BabelTimeSocket.getInstance().connected())
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,[param1,this.TEAMWAR,false]),param1);
         }
      }
      
      private function handleBattleData(param1:String, param2:String, param3:String, param4:Boolean) : void
      {
         var xml:XML = null;
         var para:TeamWarModuleParams = null;
         var battleString:String = param1;
         var Type:String = param2;
         var id:String = param3;
         var isRecord:Boolean = param4;
         var battlePara:BattleModuleParams = new BattleModuleParams();
         battlePara.battleString = battleString;
         if(Type == this.NINEGRID)
         {
            xml = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
            if(xml.@canJumpAnimation == "1")
            {
               battlePara.isRecord = true;
            }
            if(isRecord == true)
            {
               battlePara.isChallenged = true;
               AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
            }
         }
         else if(Type == this.TEAMWAR_SINGLE)
         {
            facade.sendNotification(NoticeConst.RECEIVED_BATTLE_DATA,[id,battleString]);
         }
         else
         {
            para = new TeamWarModuleParams();
            para.battleString = battleString;
            para.hid = MainData.getInstance().groupData.roleModle.hid;
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TEAM_WAR,para);
         }
      }
      
      public function indexXMLWithURL(param1:String) : XML
      {
         return this._dataLoader.getXML(param1);
      }
      
      public function preloadBattleSource(param1:Object) : void
      {
         if(this._battleDataParams != null)
         {
            this._battleDataParams.reset();
         }
         if(BattleConst.mask == null)
         {
            BattleConst.mask = new UISprite();
            BattleConst.mask.mouseEnabled = false;
            BattleConst.mask.mouseChildren = false;
         }
         BattleConst.mask.graphics.beginFill(0);
         BattleConst.mask.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         BattleConst.mask.graphics.endFill();
         DisplayHelper.removeFromStage(BattleConst.mask);
         Core.loadingView.addChild(BattleConst.mask);
         if(!(param1 is BattleModuleParams))
         {
            this._battleDataParams = new BattleModuleParams();
            this._battleDataParams.battleString = param1 as String;
            if(param1 == null)
            {
               throw new Error("战斗串为空呀-.-!::bug id : 2012-3-22 11:49:04");
            }
         }
         else
         {
            this._battleDataParams = param1 as BattleModuleParams;
         }
         var _loc2_:Array = this.getBattleAllConfigLoadList(this._battleDataParams.battleString);
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
         this._dataLoader.load(_loc2_,this.onConfigLoadComplete,null,null,0,this.onLoadError,50);
      }
      
      public function getBattleAllConfigLoadList(param1:String) : Array
      {
         var byte:ByteArray = null;
         var parsedBattleData:Object = null;
         var battleString:String = param1;
         var loadList:Array = [];
         if(battleString != null && battleString != "")
         {
            byte = new ByteArray();
            try
            {
               byte = util.Base64Coder.decodeToByteArray(battleString);
               byte.position = 0;
               byte.uncompress();
               byte.position = 0;
               parsedBattleData = byte.readObject();
            }
            catch(e:*)
            {
               throw new Error("战斗串解析失败::bug id : 2012-3-20 10:52:50");
            }
            if(parsedBattleData)
            {
               loadList = this._battleSourcePraser.getConfigList(parsedBattleData);
            }
            return loadList;
         }
         throw new Error("坑爹呢?空字符串没法解析...BattleRecordPlayProxy->getBattleAllNeedLoadList::bug id : 2012-3-20 10:47:54");
      }
      
      private function onConfigLoadComplete() : void
      {
         var _loc1_:Array = this.getBattleAllNeedLoadList(this._battleDataParams.battleString);
         this._dataLoader.load(_loc1_,this.onAllLoadComplete,this.onPercent,null,0,this.onLoadError,50);
      }
      
      private function getBattleAllNeedLoadList(param1:String) : Array
      {
         var byte:ByteArray = null;
         var parsedBattleData:Object = null;
         var battleString:String = param1;
         var loadList:Array = [];
         if(battleString != null && battleString != "")
         {
            byte = new ByteArray();
            try
            {
               byte = util.Base64Coder.decodeToByteArray(battleString);
               byte.position = 0;
               byte.uncompress();
               byte.position = 0;
               parsedBattleData = byte.readObject();
            }
            catch(e:*)
            {
               throw new Error("战斗串解析失败::bug id : 2012-3-20 10:52:50");
            }
            if(parsedBattleData)
            {
               this._battleSourcePraser.reset();
               this._battleSourcePraser.data = parsedBattleData;
               loadList = this._battleSourcePraser.battleModuleNeedLoadList;
            }
            return loadList;
         }
         throw new Error("坑爹呢?空字符串没法解析...BattleRecordPlayProxy->getBattleAllNeedLoadList::bug id : 2012-3-20 10:47:54");
      }
      
      private function onAllLoadComplete() : void
      {
         var xml:XML;
         var cost:Number = NaN;
         var str:String = null;
         this._loadEndTime = new Date();
         if(this._loadStartTime)
         {
            cost = this._loadEndTime.getTime() - this._loadStartTime.getTime();
            if(cost > 0)
            {
               cost /= 1000;
               str = "";
               str += "name: battleSourceLoadingCost\n";
               str += "message:battle load source cost : " + cost.toFixed(1) + "sec \n";
               BabelTimeSocket.getInstance().connected() && BabelTimeSocket.getInstance().sendMessage("gm.reportClientError",new SocketCallback(""),str);
            }
         }
         xml = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
         if(xml.@canJumpAnimation == "1")
         {
            this._battleDataParams.isRecord = true;
         }
         GameScene.enterScene(GameScene.BATTLE,this._battleDataParams);
      }
      
      private function onLoadError() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.BATTLE_SOURCE_LOADER_ERROR);
      }
      
      private function onPercent() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[this._dataLoader.proPercent,Globalization.getString("battle.55")]);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_BATTLE_STRING_RECORD,this.handleBattleResult);
         this._battleSourcePraser = new BattleLoadSourceAnalyzer();
         this._dataLoader = Core.dataLib;
      }
      
      private function handleBattleResult(param1:SocketDataEvent) : void
      {
         var battlePara:BattleModuleParams;
         var xml:XML = null;
         var para:TeamWarModuleParams = null;
         var e:SocketDataEvent = param1;
         this.dic[String(e.callbackParames[0])] = e.data;
         clientTrace("战斗串:" + e.data);
         battlePara = new BattleModuleParams();
         battlePara.battleString = e.data as String;
         if(e.callbackParames[1] == this.NINEGRID)
         {
            xml = XmlManager.vipConfing.elements().(@level == MainData.getInstance().userData.vip)[0];
            if(xml.@canJumpAnimation == "1")
            {
               battlePara.isRecord = true;
            }
            if(Boolean(e.callbackParames[2]) && e.callbackParames[2] == true)
            {
               battlePara.isChallenged = true;
               AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.ENTER_BATTLE,battlePara);
            }
         }
         else if(e.callbackParames[1] == this.TEAMWAR_SINGLE)
         {
            AppFacade.instance.sendNotification(NoticeConst.RECEIVED_BATTLE_DATA,[e.callbackParames[0],e.data]);
         }
         else
         {
            para = new TeamWarModuleParams();
            para.battleString = e.data as String;
            para.hid = MainData.getInstance().groupData.roleModle.hid;
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TEAM_WAR,para);
         }
      }
      
      public function get battckBackGroudImageData() : BitmapData
      {
         return this._dataLoader.getImgData(this._battleSourcePraser.backGroundURL);
      }
      
      public function get modelConfigXMLList() : Array
      {
         return this._battleSourcePraser.roleModelConfig;
      }
   }
}

