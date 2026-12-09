package application.model
{
   import application.view.components.AlertInfo;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import battleConfig.CallBackNames;
   import com.hurlant.crypto.Crypto;
   import flash.utils.ByteArray;
   import game.Environment;
   import game.clientTrace;
   import game.data.battle.BattleLoadSourceAnalyzer;
   import game.modules.card.manager.CardManager;
   import game.net.BabelTimeSocket;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import model.GameResultModel;
   import model.PlayerListModel;
   import model.PlayerModel;
   import model.TeamInfoModel;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import sourceManager.SourceManager;
   
   public class BattleDataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "Battle9GirdDataProxy";
      
      private var _socketData:String;
      
      private var _battleData:Object;
      
      private var _loadSource:BattleLoadSourceAnalyzer;
      
      private var _gameResult:GameResultModel;
      
      private var _playerTeamModel:TeamInfoModel;
      
      private var _armyTeamModel:TeamInfoModel;
      
      private var _battleRecordURL:String;
      
      private var _cardModule:Boolean;
      
      public var bossid:int = 0;
      
      public var backGroundid:uint = 0;
      
      public var musicid:int = 0;
      
      public var bossMode:Boolean;
      
      public var blood_mastername:*;
      
      public var worldteam_name_left:*;
      
      public var worldteam_name_right:*;
      
      public var currentSelectedHeroInfoModel:PlayerModel;
      
      public function BattleDataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         try
         {
            if(!SourceManager.record)
            {
               BabelTimeSocket.getInstance().regCallback(CallBackNames.HANDLE_BATTLE_DATA,this.getBattleDataBack);
            }
         }
         catch(e:Error)
         {
         }
      }
      
      override public function onRemove() : void
      {
         this.bossid = 0;
         if(!SourceManager.record)
         {
            BabelTimeSocket.getInstance().removeCallback(CallBackNames.HANDLE_BATTLE_DATA,this.getBattleDataBack);
         }
      }
      
      private function getBattleDataBack(param1:SocketDataEvent) : void
      {
         var _loc2_:ByteArray = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         clientTrace("==============接受到数据:");
         if(param1.error == "ok" || SourceManager.instance.fakeBattleData)
         {
            if(!this._loadSource)
            {
               this._loadSource = new BattleLoadSourceAnalyzer();
            }
            else
            {
               this._loadSource.reset();
            }
            _loc2_ = new ByteArray();
            clientTrace(param1.data as String);
            this.socketData = param1.data as String;
            _loc2_ = Base64Coder.decodeToByteArray(this.socketData);
            _loc2_.position = 0;
            _loc2_.uncompress();
            _loc2_.position = 0;
            this._battleData = _loc2_.readObject();
            this._loadSource.data = this._battleData;
            if(SourceManager.instance.fakeBattleData && Boolean(this._battleData.battle))
            {
               _loc3_ = this._battleData.battle;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(Boolean(_loc3_[_loc4_].arrReaction) && Boolean(_loc3_[_loc4_].arrReaction[0].reaction))
                  {
                     _loc3_[_loc4_].arrReaction[0].reaction = 3;
                  }
                  _loc4_++;
               }
            }
            sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,this._battleData);
            return;
         }
         PopUpCenter.addPopUp("alertInfo",new AlertInfo("socket 返回数据状态错误,错误代码:" + param1.error),true,true);
         throw new Error("socket error = " + param1.error);
      }
      
      public function getRoleModelList() : Array
      {
         if(!this._loadSource)
         {
            this._loadSource = new BattleLoadSourceAnalyzer();
         }
         else
         {
            this._loadSource.reset();
         }
         this._loadSource.data = this.regetBattleData();
         return this._loadSource.roleIdList;
      }
      
      public function getAnimationList() : Array
      {
         if(!this._loadSource)
         {
            this._loadSource = new BattleLoadSourceAnalyzer();
         }
         else
         {
            this._loadSource.reset();
         }
         var _loc1_:Array = [];
         this._loadSource.data = this.regetBattleData();
         return this._loadSource.allSkillAnimationName;
      }
      
      public function getSourceNeedLoadList() : Array
      {
         if(!this._loadSource)
         {
            this._loadSource = new BattleLoadSourceAnalyzer();
         }
         else
         {
            this._loadSource.reset();
         }
         this._loadSource.data = this.regetBattleData();
         return this._loadSource.needLoadList;
      }
      
      public function getConfigsNeedLoadList() : Array
      {
         if(!this._loadSource)
         {
            this._loadSource = new BattleLoadSourceAnalyzer();
         }
         else
         {
            this._loadSource.reset();
         }
         return this._loadSource.getConfigList(this.regetBattleData());
      }
      
      public function regetBattleData() : Object
      {
         var data:Object = null;
         var flashVars:Object = null;
         var url:String = null;
         var sid:String = null;
         var dataArray:Array = null;
         var i:int = 0;
         var nameS:String = null;
         var info:Array = null;
         var type:int = 0;
         var monsterinfo:Monstersquad = null;
         var army:Army = null;
         var byte:ByteArray = new ByteArray();
         try
         {
            byte = Base64Coder.decodeToByteArray(this._socketData);
            byte.position = 0;
            byte.uncompress();
            data = byte.readObject();
            if(SourceManager.instance.fakeBattleData && Boolean(data.battle))
            {
               dataArray = data.battle;
               i = 0;
               while(i < dataArray.length)
               {
                  if(Boolean(dataArray[i].arrReaction) && Boolean(dataArray[i].arrReaction[0].reaction))
                  {
                     dataArray[i].arrReaction[0].reaction = 3;
                  }
                  i++;
               }
            }
            flashVars = Environment.loadingParams;
            if(Boolean(flashVars) && flashVars.hasOwnProperty("recordUrl"))
            {
               url = flashVars.recordUrl;
            }
            else
            {
               url = "http://www.zuiyouxi.com/game/replay";
            }
            if(!data.hasOwnProperty("url_brid") || data["url_brid"] == null || String(data["url_brid"]) == "null" || String(data["url_brid"]) == "")
            {
               data["url_brid"] = Crypto.encryptNumber(Number(data.brid));
            }
            BattleConfiger.getInstance().battlePara.brid = data.brid;
            sid = BattleConfiger.getInstance().battlePara.serverid;
            if(this.cardModule)
            {
               this._battleRecordURL = url + "?serverid=" + Core.cardServer + "&bid=" + data.url_brid;
            }
            else
            {
               this._battleRecordURL = url + "?serverid=" + Config.serverID + "&bid=" + data.url_brid;
            }
         }
         catch(e:*)
         {
            return null;
         }
         if(int(data.type) == 18)
         {
            nameS = data.team1.name;
            info = nameS.split(",");
            try
            {
               data.team1.name = CardManager.getName(info[0],info[1]);
            }
            catch(e:*)
            {
               data.team1.name = "";
            }
            nameS = data.team2.name;
            info = nameS.split(",");
            try
            {
               data.team2.name = CardManager.getName(info[0],info[1]);
            }
            catch(e:*)
            {
               data.team2.name = "";
            }
            if(SourceManager.record)
            {
               BattleConfiger.getInstance().battlePara.selfLeaderName = data.team1.name;
               BattleConfiger.getInstance().battlePara.armyLeaderName = data.team2.name;
            }
            this._cardModule = true;
         }
         try
         {
            this.bossid = 0;
            this.backGroundid = data.bgId;
            if(data != null)
            {
               type = int(data.type);
               if(type == GameResultModel.TYPE_TEAM || type == GameResultModel.TYPE_COPY || type == GameResultModel.TYPE_BOSS || type == GameResultModel.GUILD_DEFEND)
               {
                  if(type == GameResultModel.GUILD_DEFEND)
                  {
                     monsterinfo = CopyManager.getMonstersquad(data.team2.uid);
                  }
                  else
                  {
                     army = CopyManager.getArmy(data.team2.uid);
                     if(army != null)
                     {
                        monsterinfo = CopyManager.getMonstersquad(army.monstersquadID);
                     }
                  }
                  if(monsterinfo)
                  {
                     this.bossid = int(monsterinfo.bossID);
                  }
               }
            }
         }
         catch(e:*)
         {
            this.bossid = 0;
         }
         this.musicid = data.musicId;
         if(!data || !data.hasOwnProperty("team1") || !data.hasOwnProperty("team2") || !data.hasOwnProperty("battle"))
         {
            Config.clientDebug && PopUpCenter.alertWin("原始战斗数据错误,未包含team1,team2或battle必要属性,socketData:" + this._socketData);
         }
         if(this._playerTeamModel == null)
         {
            this._playerTeamModel = new TeamInfoModel();
         }
         this._playerTeamModel.data = data.team1;
         if(this._armyTeamModel == null)
         {
            this._armyTeamModel = new TeamInfoModel();
         }
         this._armyTeamModel.data = data.team2;
         return data;
      }
      
      public function iniBattleData() : void
      {
         if(!this._gameResult)
         {
            this._gameResult = new GameResultModel();
         }
         this._gameResult.data = this.regetBattleData();
         this.blood_mastername = null;
         this.worldteam_name_left = null;
         this.worldteam_name_right = null;
         this._battleData.reward && this._battleData.reward.blood_mastername && (this.blood_mastername = this._battleData.reward.blood_mastername);
         this._battleData.reward && this._battleData.reward.worldteam_name_left && (this.worldteam_name_left = this._battleData.reward.worldteam_name_left);
         this._battleData.reward && this._battleData.reward.worldteam_name_right && (this.worldteam_name_right = this._battleData.reward.worldteam_name_right);
         PlayerListModel.instance.grid = SourceManager.instance.grid;
         PlayerListModel.instance.teamAData = this._battleData.team1.arrHero;
         PlayerListModel.instance.teamBData = this._battleData.team2.arrHero;
         if(Boolean(this._battleData.team2) && Boolean(this._battleData.team2.hasOwnProperty("isPlayer")))
         {
            PlayerListModel.instance.teamBIsHero = this._battleData.team2.isPlayer;
         }
         if(Boolean(this._battleData.team1) && Boolean(this._battleData.team1.hasOwnProperty("isPlayer")))
         {
            PlayerListModel.instance.teamAIsHero = this._battleData.team1.isPlayer;
         }
         var _loc1_:int = int(this._battleData.team1.formation);
         PlayerListModel.instance.teamAFormationID = _loc1_;
         _loc1_ = int(this._battleData.team2.formation);
         PlayerListModel.instance.teamBFormationID = _loc1_;
      }
      
      public function iniGameResultModel() : void
      {
         if(!this._gameResult)
         {
            this._gameResult = new GameResultModel();
         }
         this._gameResult.data = this.regetBattleData();
      }
      
      public function fakeData() : void
      {
         this._battleData = {};
         this._battleData.battle = [{
            "action":1,
            "attacker":1,
            "defender":2,
            "rage":25,
            "arrReaction":[{
               "arrDamage":[{
                  "damageType":1,
                  "damageValue":111
               },{
                  "damageType":4,
                  "damageValue":444
               },{
                  "damageType":5,
                  "damageValue":555
               },{
                  "damageType":6,
                  "damageValue":666
               },{
                  "damageType":7,
                  "damageValue":777
               }],
               "defender":2,
               "reaction":1
            }]
         }];
         this._battleData.team1 = [{
            "name":"A1",
            "position":0,
            "uid":1,
            "currHp":10001,
            "maxHp":10001
         }];
         this._battleData.team2 = [{
            "name":"B1",
            "position":2,
            "uid":2,
            "currHp":10001,
            "maxHp":10001
         }];
         this.sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,this._battleData);
      }
      
      public function get backGroundURL() : String
      {
         return this._loadSource.backGroundURL;
      }
      
      public function get gameResult() : GameResultModel
      {
         return this._gameResult;
      }
      
      public function get battleData() : Object
      {
         return this._battleData;
      }
      
      public function set battleData(param1:Object) : void
      {
         this._battleData = param1;
      }
      
      public function get socketData() : String
      {
         return this._socketData;
      }
      
      public function set socketData(param1:String) : void
      {
         this._socketData = param1;
         if(SourceManager.instance.fakeBattleData)
         {
            SourceManager.mode = SourceManager.MODE_ONLINE;
            this._socketData = "eJylVU1v00AQzdpTt2snEU5SkGl7apGiqqogVNATFxBQiQMtCCEhIbbxmlh1ErOxJeCCXKreOKcH/gR/pH8p7EeaxBtQk/RgaWYyO2/mvcmu7aDSMUmSiOINZDsIM/KZgufyEGmeUAanf/p916cB7fjcO/+1VSLNJOx2IPMc1k07PqA7hLEjqsLYFFUM8CyR67JhGKDKk56RNq+OHZGy6kvn7beY8grKeUeilMIL8XMFoAYFZS2NLGtkLQsLCRsEkCX7XAFsAyqqHlSoDAYadiQSN2X0YgWyxjhTdivCZUC3VHcVQDX4PnMjTkASEpljJFFNMsCR1iZ74qEywCTK6qLjXkyPq0/weL7aQ5JGbGaH0yT1NYhXM0PczvPTv+LHs8Eo5vdGw8jchebIiW1cI3ZzAQhNZSOvcq58/eZK6BPoSjyZF2IwGPzOS3HXBrOIl66G2JxEMGpwem92iH/xwEtkP24upXmNlJ8WIOJnXs31McrUFGYNerMjuPzee9oKI19Vy8NsjGFKx2kQUKYcVzkHPnzAibgh17HPbxjwRrca+v+e6PToe/J6rn9slcQxI2GPRJb53EkoaT9QC7LcCn1ZHrcSbl26Tpt8fRnD2ftSM2VMWq6wjsSLUqjSL2kYH3SCLnLjbi+Ur4Jk581JGEW8ZX4TVMXrI32+iwKkLunahsvKDpx93OXffSg00B7AI3libZ9rhWRbDdVWXWzLtmU+3IFzY5d/wwMFdaCxryYUaVs8bU9LQyrtUKShv8EM97M=";
         }
         this.regetBattleData();
      }
      
      public function get playerTeamModel() : TeamInfoModel
      {
         return this._playerTeamModel;
      }
      
      public function get armyTeamModel() : TeamInfoModel
      {
         return this._armyTeamModel;
      }
      
      public function set armyTeamModel(param1:TeamInfoModel) : void
      {
         this._armyTeamModel = param1;
      }
      
      public function get battleRecordURL() : String
      {
         return this._battleRecordURL;
      }
      
      public function get cardModule() : Boolean
      {
         return this._cardModule;
      }
   }
}

