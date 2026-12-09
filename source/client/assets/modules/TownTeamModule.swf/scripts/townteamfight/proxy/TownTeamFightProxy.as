package townteamfight.proxy
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import game.data.*;
   import game.data.battle.BattleModuleParams;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.GlobalDataManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import townteamfight.utils.GL;
   import townteamfight.view.AnswerComp;
   import townteamfight.view.CardComp;
   import util.Globalization;
   import util.TextStyle;
   
   public class TownTeamFightProxy extends Proxy
   {
      
      public static var NAME:String = "TownTeamFightProxy";
      
      public var triggerId:int;
      
      public var rewardBelly:int;
      
      public var rewardExperience:int;
      
      public var rewardGoods:Vector.<Vector.<int>>;
      
      private var _copyXML:XML;
      
      private var _score:Array;
      
      private var _scoreReward:Array;
      
      public var cardTurnGold:Array;
      
      public var question:Dictionary;
      
      private var _fighting:Boolean = false;
      
      private var endData:Object;
      
      public var cardTurnNum:int;
      
      private var popMsgId:uint = 0;
      
      private var poping:Boolean = false;
      
      public var dropGoods:Array;
      
      public var cardTurnMembers:Array;
      
      public var cardRewards:Array;
      
      public var leftCardReward:Array;
      
      public var selectedCardComp:CardComp;
      
      public var shuffleCardTurnGold:Vector.<int>;
      
      public var shuffleCardTurnRemainingTimes:int;
      
      private var _status:Boolean;
      
      private var _isCreator:Boolean;
      
      private var _allPass:Boolean;
      
      private var _keyScore:String;
      
      private var _teamNum:int;
      
      private var _isDirectlyPass:Boolean;
      
      public function TownTeamFightProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._regSocketCallback();
         this._config();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         this._isDirectlyPass = false;
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_FIGHT_INIT,this.onInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_FIGHT_KICK,this.onKick);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_BOX_OPEN,this.reTownTeamBoxOpen);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYOBJ,this.onTownTeamModifyObj);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYUSER,this.onTownTeamModifyUser);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_BOSS_BATTLERESULT,this.onTownTeamBattleResult);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_END,this.onEndStep1);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWNFIGHT_DIRECTLYPASS,this.onEndStep);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_ON_QUESTION,this._reOnQuestion);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_DEALCARD,this._reDealCard);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_SHUFFLE_DEALCARD,this._reShuffleDealCard);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWNFIGHT_REDEALDIRECTLYPASSCARD,this._reShuffleDealCard);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_FLOPCARD,this._reFlopCardSelf);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWNFIGHT_DIRECTPASSFLOPCARD,this._reFlopCardSelf);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_REWARDCARD,this._reRewardCardSelf);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ABYSSCOPY_FLOPCARD,this._flopCard);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ABYSSCOPY_REWADCARD,this._rewadCard);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWN_TEAM_FIGHT_INIT,this.onInit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWN_TEAM_FIGHT_KICK,this.onKick);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWN_TEAM_BOX_OPEN,this.reTownTeamBoxOpen);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYOBJ,this.onTownTeamModifyObj);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TOWN_TEAM_BOSS_MODIFYUSER,this.onTownTeamModifyUser);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TOWN_TEAM_BOSS_BATTLERESULT,this.onTownTeamBattleResult);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TOWN_TEAM_END,this.onEndStep1);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TOWNFIGHT_DIRECTLYPASS,this.onEndStep);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_ON_QUESTION,this._reOnQuestion);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_DEALCARD,this._reDealCard);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_SHUFFLE_DEALCARD,this._reShuffleDealCard);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWNFIGHT_REDEALDIRECTLYPASSCARD,this._reShuffleDealCard);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_FLOPCARD,this._reFlopCardSelf);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWNFIGHT_DIRECTPASSFLOPCARD,this._reFlopCardSelf);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_REWARDCARD,this._reRewardCardSelf);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ABYSSCOPY_FLOPCARD,this._flopCard);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ABYSSCOPY_REWADCARD,this._rewadCard);
      }
      
      private function delPlayer(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         for each(_loc3_ in data)
         {
            _loc4_ = int(_loc3_.uid);
            _loc5_ = _loc2_.townTeamUsersHash[_loc4_];
            if(_loc5_)
            {
               delete _loc2_.townTeamUsersHash[_loc4_];
               _loc6_ = int(_loc2_.townTeamUsers.indexOf(_loc5_));
               _loc6_ != -1 && _loc2_.townTeamUsers.splice(_loc6_,1);
            }
         }
         this.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS);
      }
      
      private function _config() : void
      {
         var mapid:int = 0;
         var roomXML:XML = null;
         var scoreRewardTemp:Array = null;
         var i:int = 0;
         var questionXMLList:XMLList = null;
         var note:XML = null;
         var option:Vector.<String> = null;
         var j:int = 0;
         var shuffleCardTurnGoldArr:Array = null;
         var k:int = 0;
         mapid = int(GlobalDataManager.instance.heroInfo.mapid);
         roomXML = XmlManager.abyss_room.abyss_room.(@townId == mapid)[0];
         this._copyXML = XmlManager.abyss_copyHash[roomXML.@copyId];
         this.dropGoods = String(this._copyXML.@dropGoods).split(",");
         this.rewardGoods = this._rewardGoods(String(this._copyXML.@rewardGoods));
         this.rewardExperience = int(this._copyXML.@rewardExperience);
         this.rewardBelly = int(this._copyXML.@rewardBelly);
         scoreRewardTemp = String(this._copyXML.@scoreReward).split(",");
         this._scoreReward = [];
         i = scoreRewardTemp.length - 1;
         while(i > -1)
         {
            this._scoreReward[i] = String(scoreRewardTemp[i]).split("|");
            i--;
         }
         this.cardTurnGold = String(XmlManager.abyss_user.abyss_user[0].@cardTurnGold).split(",");
         this.question = new Dictionary();
         questionXMLList = XmlManager.abyss_question.abyss_question;
         j = questionXMLList.length() - 1;
         while(j > -1)
         {
            note = questionXMLList[j];
            option = new Vector.<String>();
            k = 1;
            while(k < 4)
            {
               option[k - 1] = note.attribute("question" + k + "Content");
               k++;
            }
            this.question[String(note.@id)] = [String(note.@name),String(note.@content),option];
            j--;
         }
         shuffleCardTurnGoldArr = String(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@abyss_change).split(TextStyle.CHAR_COMMA);
         if(shuffleCardTurnGoldArr.length == 1 && shuffleCardTurnGoldArr[0] == "")
         {
            shuffleCardTurnGoldArr.length = 0;
         }
         this.shuffleCardTurnGold = Vector.<int>(shuffleCardTurnGoldArr);
         this.shuffleCardTurnRemainingTimes = this.shuffleCardTurnGold.length;
      }
      
      private function _rewardGoods(param1:String) : Vector.<Vector.<int>>
      {
         var _loc2_:Vector.<Vector.<int>> = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         if(param1 == "")
         {
            _loc2_ = new Vector.<Vector.<int>>();
         }
         else
         {
            _loc3_ = param1.split(",");
            _loc4_ = int(_loc3_.length);
            _loc2_ = new Vector.<Vector.<int>>(_loc4_,true);
            _loc5_ = int(_loc4_ - 1);
            while(_loc5_ > -1)
            {
               _loc2_[_loc5_] = Vector.<int>(String(_loc3_[_loc5_]).split("|"));
               _loc2_[_loc5_].fixed = true;
               _loc5_--;
            }
         }
         return _loc2_;
      }
      
      public function scoreLetter(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:* = 0;
         _loc3_ = int(this._score.length - 1);
         while(_loc3_ > -1)
         {
            if(param1 >= int(this._score[_loc3_][0]))
            {
               _loc2_ = this._score[_loc3_][1];
               break;
            }
            _loc3_--;
         }
         if(_loc2_ == null)
         {
            _loc2_ = this._score[0][1];
         }
         var _loc4_:Number = 0;
         var _loc5_:int = int(this._scoreReward.length);
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            if(param1 < int(this._scoreReward[_loc3_][0]))
            {
               break;
            }
            _loc4_ = int(this._scoreReward[_loc3_][1]);
            _loc3_++;
         }
         _loc4_ = 1 + _loc4_ / 10000;
         this.rewardBelly *= _loc4_;
         this.rewardExperience *= _loc4_;
         return _loc2_;
      }
      
      public function dealCard() : void
      {
         var mapid:int = 0;
         var xml:XML = null;
         var copyId:int = 0;
         if(this._isDirectlyPass)
         {
            mapid = int(GlobalDataManager.instance.heroInfo.mapid);
            xml = XmlManager.abyss_room.abyss_room.(@townId == mapid)[0];
            copyId = int(xml.@copyId);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWNFIGHT_DEALDIRECTLYPASSCARD,new SocketCallback(NetConst.RE_TOWNFIGHT_DEALDIRECTLYPASSCARD),copyId);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_DEALCARD,new SocketCallback(NetConst.RE_ABYSSCOPY_DEALCARD));
         }
      }
      
      private function _reDealCard(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         var _loc2_:Array = [];
         this.cardRewards = [];
         for(_loc5_ in param1.data)
         {
            _loc3_ = int(_loc5_);
            if(MainData.getInstance().userData.uid == _loc3_)
            {
               _loc7_ = true;
            }
            else
            {
               _loc7_ = false;
               _loc4_ = {};
            }
            for(_loc6_ in param1.data[_loc5_])
            {
               if(_loc7_)
               {
                  this.cardRewards[this.cardRewards.length] = this._rewardData(param1.data[_loc5_][_loc6_].cardId,param1.data[_loc5_][_loc6_].drop);
               }
               else
               {
                  _loc4_[_loc6_] = this._rewardData(param1.data[_loc5_][_loc6_].cardId,param1.data[_loc5_][_loc6_].drop);
               }
            }
            if(!_loc7_)
            {
               _loc2_[_loc2_.length] = [_loc3_,_loc4_];
            }
         }
         this.leftCardReward = this.cardRewards.slice();
         this._cardTurnMembers();
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_INIT_DATA,_loc2_);
      }
      
      public function shuffleDealCard(param1:int) : void
      {
         if(this._isDirectlyPass)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWNFIGHT_REDEALDIRECTLYPASSCARD,new SocketCallback(NetConst.RE_TOWNFIGHT_REDEALDIRECTLYPASSCARD,[param1]));
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_SHUFFLE_DEALCARD,new SocketCallback(NetConst.RE_ABYSSCOPY_SHUFFLE_DEALCARD,[param1]));
         }
      }
      
      private function _reShuffleDealCard(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         this.cardRewards.length = 0;
         for(_loc2_ in param1.data)
         {
            this.cardRewards[this.cardRewards.length] = this._rewardData(param1.data[_loc2_].cardId,param1.data[_loc2_].drop);
         }
         this.leftCardReward = this.cardRewards.slice();
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         --this.shuffleCardTurnRemainingTimes;
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_SHUFFLE);
      }
      
      private function _rewardData(param1:int, param2:Object) : Array
      {
         var node:XML = null;
         var txt:String = null;
         var belly:int = 0;
         var exp:int = 0;
         var element:int = 0;
         var power:int = 0;
         var goodIDs:Array = null;
         var goods:Vector.<Vector.<int>> = null;
         var goodsConfig:Array = null;
         var i:int = 0;
         var key:String = null;
         var cardID:int = param1;
         var drop:Object = param2;
         node = XmlManager.abyss_card.abyss_card.(@id == cardID)[0];
         txt = "";
         belly = int(node.@addBelly);
         if(belly)
         {
            txt += GL.BELLY + "： " + belly + "\n";
         }
         exp = int(node.@addExperience);
         if(exp)
         {
            txt += GL.EXP + "： " + exp + "\n";
         }
         element = int(node.@elementTone);
         if(element)
         {
            txt += GL.ELEMENT_STONE + "： " + element + "\n";
         }
         power = int(node.@powerTone);
         if(power)
         {
            txt += GL.POWER_STONE + "： " + power + "\n";
         }
         goodIDs = [];
         goods = new Vector.<Vector.<int>>();
         if(String(node.@idAndCount) != "")
         {
            goodsConfig = String(node.@idAndCount).split(",");
            i = 0;
            while(i < goodsConfig.length)
            {
               goods[i] = Vector.<int>(String(goodsConfig[i]).split("|"));
               goodIDs[goodIDs.length] = goods[i][0];
               i++;
            }
         }
         if(drop)
         {
            for(key in drop)
            {
               goods[goods.length] = Vector.<int>([int(key),int(drop[key])]);
               goodIDs[goodIDs.length] = int(key);
            }
         }
         return [txt,goods,cardID,belly,exp,goodIDs];
      }
      
      public function flopCardSelf(param1:int, param2:int) : void
      {
         if(this._isDirectlyPass)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWNFIGHT_DIRECTPASSFLOPCARD,new SocketCallback(NetConst.RE_TOWNFIGHT_DIRECTPASSFLOPCARD,[param1,param2]),param2);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_FLOPCARD,new SocketCallback(NetConst.RE_ABYSSCOPY_FLOPCARD,[param1,param2]),param2);
         }
      }
      
      private function _reFlopCardSelf(param1:SocketDataEvent) : void
      {
         ++this.cardTurnNum;
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:String = param1.callbackParames[1];
         var _loc4_:Object = {};
         var _loc5_:* = int(this.leftCardReward.length - 1);
         while(_loc5_ > -1)
         {
            if(this.leftCardReward[_loc5_][2] == int(param1.data.cardId))
            {
               _loc4_[_loc3_] = this.leftCardReward.splice(_loc5_,1)[0];
            }
            _loc5_--;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.gold;
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_UPDATA,[[_loc2_,_loc4_]]);
      }
      
      public function rewardCardSelf(param1:Number, param2:Number, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_REWARDCARD,new SocketCallback(NetConst.RE_ABYSSCOPY_REWARDCARD,[param1,param2,param3,param4]),param4);
      }
      
      private function _reRewardCardSelf(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         var _loc2_:Array = param1.callbackParames as Array;
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc2_[0];
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc2_[1];
         data = [_loc2_[2],_loc2_[3],this.leftCardReward];
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_REWARD,data);
         if(param1.data.grid)
         {
            _loc3_ = param1.data.grid;
            for(_loc4_ in _loc3_)
            {
               _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               MainData.getInstance().bagData.getBagByGridIndex(_loc4_).addGrid(_loc4_,_loc5_);
            }
         }
      }
      
      private function _flopCard(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data.uid);
         var _loc3_:String = param1.data.index;
         var _loc4_:Object = {};
         _loc4_[_loc3_] = this._rewardData(param1.data.cardId,param1.data.drop);
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_UPDATA,[[_loc2_,_loc4_]]);
      }
      
      private function _rewadCard(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_REWARD,[param1.data.uid,param1.data.index,null]);
      }
      
      public function onQuestion(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_ON_QUESTION,new SocketCallback(NetConst.RE_ABYSSCOPY_ON_QUESTION),this.triggerId,param1);
      }
      
      private function _reOnQuestion(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleModuleParams = null;
         if(param1.data.btStr)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.data.btStr;
            _loc2_.brid = null;
            _loc2_.endTalkid = 0;
            _loc2_.isChallenged = true;
            _loc2_.isFirstFight = false;
            _loc2_.isRecord = false;
            _loc2_.roundList = [];
            _loc2_.talkidList = [];
            sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
         }
      }
      
      private function onEndStep1(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            if(this._fighting)
            {
               this.endData = param1.data;
               return;
            }
            this.doEndStep1(param1.data);
         }
      }
      
      private function doEndStep1(param1:Object) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.uid);
         var _loc3_:int = int(param1.score);
         this.endData = null;
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_END_STEP1,_loc3_);
      }
      
      private function onEndStep(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(param1.error == "ok")
         {
            if(this._fighting)
            {
               this.endData = param1.data;
               return;
            }
            for(_loc3_ in param1.data)
            {
               if(int(_loc3_) == MainData.getInstance().userData.uid)
               {
                  _loc2_ = int(param1.data[_loc3_]);
               }
            }
            this.doEndStep(_loc2_);
         }
      }
      
      private function doEndStep(param1:int) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.uid);
         this.endData = null;
         this._isDirectlyPass = true;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWNFIGHT_DEALDIRECTLYPASSCARD,this.onGetCardHandler);
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_END_STEP1,param1);
      }
      
      private function reTownTeamBoxOpen(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         if(param1.data.ret != "ok")
         {
            return;
         }
         if(param1.data.questId)
         {
            this.triggerId = param1.callbackParames[0];
            _loc2_ = this.question[param1.data.questId.toString()];
            PopUpCenter.addPopUp(AnswerComp.NAME,new AnswerComp(_loc2_[0],_loc2_[1],_loc2_[2]),true,true);
            return;
         }
      }
      
      private function onKick(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.RE_TOWN_TEAM_FIGHT_KICK,param1.data.uid);
      }
      
      private function onInit(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         _loc2_.townTeamLeaderId = MainData.getInstance().userData.uid + 1;
         var _loc3_:Array = [];
         for(_loc6_ in _loc2_.townTeamUsersHash)
         {
            delete _loc2_.townTeamUsersHash[_loc6_];
         }
         _loc7_ = param1.data;
         _loc8_ = 0;
         for(_loc4_ in _loc7_)
         {
            _loc5_ = _loc7_[_loc4_];
            _loc5_.uid = _loc4_;
            _loc5_.index = ++_loc8_;
            _loc5_.captain && (_loc5_.index = 0);
            if(MainData.getInstance().userData.uid == _loc4_)
            {
               _loc2_.townTeamMyData = _loc5_;
            }
            else
            {
               _loc3_.push(_loc5_);
            }
            _loc2_.townTeamUsersHash[_loc5_.uid] = _loc5_;
         }
         _loc2_.townTeamUsers = _loc3_;
         sendNotification(NoticeConst.SC_TOWN_TEAM_FIGHT_INIT,{"users":_loc3_});
         this._cardTurnMembers();
      }
      
      private function _cardTurnMembers() : void
      {
         var i:int;
         var self:int = 0;
         var item:* = undefined;
         var members:Array = null;
         var scoreTemp:Array = null;
         var membersTemp:Array = [];
         var data:Dictionary = (facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy).townTeamUsersHash;
         for each(item in data)
         {
            if(item.uid == MainData.getInstance().userData.uid)
            {
               self = int(membersTemp.length);
               membersTemp[membersTemp.length] = [item.uid,item.uname,UrlManager.getUserHeadUrl(XmlManager.roleConf.role.(@htid == item.htid)[0].@icon),true];
            }
            else
            {
               membersTemp[membersTemp.length] = [item.uid,item.uname,UrlManager.getUserHeadUrl(XmlManager.roleConf.role.(@htid == item.htid)[0].@icon),false];
            }
         }
         members = membersTemp.splice(self,1);
         this.cardTurnMembers = members.concat(membersTemp);
         if(this.cardTurnMembers.length == 1)
         {
            scoreTemp = String(this._copyXML.@score1).split(",");
         }
         else if(this.cardTurnMembers.length == 2)
         {
            scoreTemp = String(this._copyXML.@score2).split(",");
         }
         else if(this.cardTurnMembers.length == 3)
         {
            scoreTemp = String(this._copyXML.@score3).split(",");
         }
         this._score = [];
         i = scoreTemp.length - 1;
         while(i > -1)
         {
            this._score[i] = String(scoreTemp[i]).split("|");
            i--;
         }
      }
      
      public function init(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_FIGHT_INIT,new SocketCallback(NetConst.RE_TOWN_TEAM_FIGHT_INIT));
      }
      
      public function kick(param1:int) : void
      {
         var _loc2_:SocketDataEvent = new SocketDataEvent(NetConst.RE_TOWN_TEAM_FIGHT_KICK);
         _loc2_.data = {"uid":param1};
         this.onKick(_loc2_);
      }
      
      private function onTownTeamBattleResult(param1:SocketDataEvent) : void
      {
         var _loc4_:XML = null;
         if(param1.data.brid == 0)
         {
            return;
         }
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         var _loc3_:Array = [];
         if(!(param1.data.hasOwnProperty("anchor") && param1.data.anchor != ""))
         {
            return;
         }
         _loc4_ = XmlManager.abyss_enemyanchorHash[int(param1.data.anchor)];
         var _loc5_:String = int(param1.data.uid) == MainData.getInstance().userData.uid ? Globalization.getString("townteamfight.11") : _loc2_.townTeamUsersHash[param1.data.uid].uname;
         var _loc6_:String = _loc4_.@armyName;
         var _loc7_:String = param1.data.isWin ? "#00FFFF" : "#FF0000";
         var _loc8_:String = param1.data.isWin ? StringUtil.substitute(Globalization.getString("townteamfight.12"),_loc5_,_loc6_,param1.data.brid) : StringUtil.substitute(Globalization.getString("townteamfight.13"),_loc5_,_loc6_,param1.data.brid);
         this._fighting = param1.data.uid == MainData.getInstance().userData.uid;
         this.endData = null;
         _loc2_.townTeamMsgs.push({
            "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc8_ + "</font>",
            "type":1
         });
         this.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
      }
      
      private function onTownTeamModifyUser(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:Array = null;
         var _loc8_:String = null;
         var _loc9_:* = undefined;
         var _loc10_:int = 0;
         var _loc11_:* = undefined;
         var _loc12_:* = undefined;
         var _loc13_:String = null;
         var _loc14_:* = undefined;
         var _loc15_:String = null;
         var _loc16_:String = null;
         var _loc17_:Boolean = false;
         var _loc18_:String = null;
         var _loc19_:Array = null;
         var _loc20_:* = undefined;
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         var _loc3_:Array = [];
         for each(_loc5_ in param1.data.data)
         {
            if(Boolean(_loc5_.set) && Boolean(_loc5_.set.hasOwnProperty("online")) && !_loc5_.set.onlie)
            {
               for each(_loc4_ in _loc5_.uidList)
               {
                  _loc9_ = _loc2_.townTeamUsersHash[_loc4_];
                  delete _loc2_.townTeamUsersHash[_loc4_];
                  _loc10_ = int(_loc2_.townTeamUsers.indexOf(_loc9_));
                  _loc10_ != -1 && _loc2_.townTeamUsers.splice(_loc10_,1);
               }
               this.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS);
            }
            if(Boolean(_loc5_.uidList) && Boolean(_loc5_.delt))
            {
               for each(_loc4_ in _loc5_.uidList)
               {
                  _loc11_ = _loc2_.townTeamUsersHash[_loc4_];
                  if(_loc11_ != null)
                  {
                     _loc5_.delt.fightNum && (_loc11_.fightNum = _loc11_.fightNum + _loc5_.delt.fightNum);
                     _loc5_.delt.energy && (_loc11_.energy = _loc11_.energy + _loc5_.delt.energy);
                     _loc5_.delt.atkAdd && (_loc11_.atkAdd = _loc11_.atkAdd + _loc5_.delt.atkAdd);
                     _loc5_.delt.defAdd && (_loc11_.defAdd = _loc11_.defAdd + _loc5_.delt.defAdd);
                  }
               }
               this.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS);
            }
            if(Boolean(param1.data.cause) && Boolean(_loc5_.delt) && Boolean(_loc5_.uidList) && Boolean(_loc5_.uidList.length))
            {
               if(!(Boolean(_loc5_.delt.hasOwnProperty("fightNum")) && _loc5_.delt.fightNum < 0))
               {
                  if(param1.data.cause.objType != 6)
                  {
                     _loc12_ = _loc2_.townTeamUsersHash[int(param1.data.cause.uid)];
                     _loc13_ = _loc12_.uname;
                     if(MainData.getInstance().userData.uid == param1.data.cause.uid)
                     {
                        _loc13_ = Globalization.getString("townteamfight.11");
                     }
                     _loc14_ = XmlManager.abyss_triggerHash[param1.data.cause.objId];
                     _loc15_ = _loc14_.@name;
                     _loc16_ = int(_loc14_.@elementtype) == 0 ? Globalization.getString("townteamfight.14") : StringUtil.substitute(Globalization.getString("townteamfight.15"),_loc15_);
                     _loc17_ = int(_loc14_.@elementtype) == 0 ? true : _loc14_.@openIfAllAddtiton.toString() == "1";
                     if(_loc5_.delt.fightNum)
                     {
                        _loc3_.push(!_loc17_ ? StringUtil.substitute(Globalization.getString("townteamfight.16"),_loc13_,_loc16_,_loc5_.delt.fightNum) : StringUtil.substitute(Globalization.getString("townteamfight.17"),_loc13_,_loc16_,_loc5_.delt.fightNum));
                     }
                     if(_loc5_.delt.energy)
                     {
                        _loc3_.push(!_loc17_ ? StringUtil.substitute(Globalization.getString("townteamfight.18"),_loc13_,_loc16_,_loc5_.delt.energy) : StringUtil.substitute(Globalization.getString("townteamfight.19"),_loc13_,_loc16_,_loc5_.delt.energy));
                     }
                     if(Boolean(_loc5_.delt.atkAdd) && Boolean(_loc5_.delt.defAdd))
                     {
                        _loc3_.push(!_loc17_ ? StringUtil.substitute(Globalization.getString("townteamfight.20"),_loc13_,_loc16_,_loc5_.delt.atkAdd,_loc5_.delt.defAdd) : StringUtil.substitute(Globalization.getString("townteamfight.21"),_loc13_,_loc16_,_loc5_.delt.atkAdd,_loc5_.delt.defAdd));
                     }
                     else if(_loc5_.delt.atkAdd)
                     {
                        _loc3_.push(!_loc17_ ? StringUtil.substitute(Globalization.getString("townteamfight.22"),_loc13_,_loc16_,_loc5_.delt.atkAdd) : StringUtil.substitute(Globalization.getString("townteamfight.23"),_loc13_,_loc16_,_loc5_.delt.atkAdd));
                     }
                     else if(_loc5_.delt.defAdd)
                     {
                        _loc3_.push(!_loc17_ ? StringUtil.substitute(Globalization.getString("townteamfight.24"),_loc13_,_loc16_,_loc5_.delt.defAdd) : StringUtil.substitute(Globalization.getString("townteamfight.25"),_loc13_,_loc16_,_loc5_.delt.defAdd));
                     }
                  }
               }
            }
         }
         _loc6_ = [];
         if(Boolean(_loc3_) && Boolean(_loc3_.length))
         {
            _loc19_ = [];
            for each(_loc20_ in _loc3_)
            {
               _loc2_.townTeamMsgs.push({
                  "type":0,
                  "text":"<font size=\'12\' color=\'#FFB932\'>" + _loc20_ + "</font>"
               });
               _loc6_.push("<font size=\'16\' color=\'#00ff00\'>" + _loc20_ + "</font>");
            }
            this.sendNotification(NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS);
         }
         var _loc7_:String = "";
         for each(_loc8_ in _loc6_)
         {
            _loc7_ += _loc8_ + "\n";
         }
         _loc6_.length != 0 && sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc7_,
            "point":new Point((Core.stgW >> 1) - 40,(Core.stgH >> 1) - _loc6_.length * 15)
         });
      }
      
      private function endPopList() : void
      {
         this.popMsgId != 0 && clearInterval(this.popMsgId);
         this.popMsgId = 0;
         this.poping = false;
      }
      
      private function onTownTeamModifyObj(param1:SocketDataEvent) : void
      {
      }
      
      public function battleEnd() : void
      {
         this._fighting = false;
         if(this.endData)
         {
            this.doEndStep1(this.endData);
         }
      }
      
      public function initCardInfo(param1:int) : void
      {
      }
      
      public function directlypasscopy(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWNFIGHT_DIRECTLYPASSCOPY,this.directlypasscopyHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWNFIGHT_DIRECTLYPASSCOPY,new SocketCallback(NetConst.RE_TOWNFIGHT_DIRECTLYPASSCOPY),param1);
      }
      
      private function directlypasscopyHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWNFIGHT_DIRECTLYPASSCOPY,this.directlypasscopyHandler);
         this._isDirectlyPass = false;
         if(param1.error == "ok")
         {
            this._isDirectlyPass = true;
         }
      }
      
      private function onGetCardHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWNFIGHT_DEALDIRECTLYPASSCARD,this.onGetCardHandler);
         var _loc2_:Array = [];
         this.cardRewards = [];
         for(_loc5_ in param1.data)
         {
            _loc3_ = int(_loc5_);
            if(MainData.getInstance().userData.uid == _loc3_)
            {
               _loc7_ = true;
            }
            else
            {
               _loc7_ = false;
               _loc4_ = {};
            }
            for(_loc6_ in param1.data[_loc5_])
            {
               if(_loc7_)
               {
                  this.cardRewards[this.cardRewards.length] = this._rewardData(param1.data[_loc5_][_loc6_].cardId,param1.data[_loc5_][_loc6_].drop);
               }
               else
               {
                  _loc4_[_loc6_] = this._rewardData(param1.data[_loc5_][_loc6_].cardId,param1.data[_loc5_][_loc6_].drop);
               }
            }
            if(!_loc7_)
            {
               _loc2_[_loc2_.length] = [_loc3_,_loc4_];
            }
         }
         this.leftCardReward = this.cardRewards.slice();
         this._cardTurnMembers();
         sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_INIT_DATA,_loc2_);
      }
      
      public function initKeyInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWNFIGHT_GETDIRECTLYPASSINFO,this.getKeyInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWNFIGHT_GETDIRECTLYPASSINFO,new SocketCallback(NetConst.RE_TOWNFIGHT_GETDIRECTLYPASSINFO),param1);
      }
      
      private function getKeyInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOWNFIGHT_GETDIRECTLYPASSINFO,this.getKeyInfoHandler);
         if(param1.error == "ok")
         {
            this._status = param1.data.status;
            this._isCreator = param1.data.isCreator;
            this._allPass = param1.data.allpass;
            this._teamNum = param1.data.teamNum;
            if(param1.data.score == 0)
            {
               this._keyScore = Globalization.getString("user.8");
            }
            else
            {
               this._keyScore = this.scoreLetter(param1.data.score).toLocaleUpperCase();
            }
            sendNotification(NoticeConst.SC_TOWNFIGHT_KEYINFO);
         }
      }
      
      public function get status() : Boolean
      {
         return this._status;
      }
      
      public function get isCreator() : Boolean
      {
         return this._isCreator;
      }
      
      public function get allPass() : Boolean
      {
         return this._allPass;
      }
      
      public function get keyScore() : String
      {
         return this._keyScore;
      }
      
      public function get teamNum() : int
      {
         return this._teamNum;
      }
   }
}

