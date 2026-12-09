package WorldResBattleList.mediator
{
   import WorldResBattleList.command.CmdBattleFieldGoldOpenFlag;
   import WorldResBattleList.command.CmdBattleFieldInspire;
   import WorldResBattleList.command.CmdBattleFieldJoinChallenge;
   import WorldResBattleList.command.CmdBattleFieldLeave;
   import WorldResBattleList.command.CmdBattleFieldVote;
   import WorldResBattleList.events.BattleFieldEvent;
   import WorldResBattleList.proxy.BFModel;
   import WorldResBattleList.proxy.WRBLProxy;
   import WorldResBattleList.ui.BFModulePart;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.worldRes.WorldResConfigManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BFMediator extends PirateMediator
   {
      
      private static const NAME:String = "BFMediator";
      
      private var vc:BFModulePart;
      
      private const INSPRITE_MODE_GOLD:String = "gold";
      
      private const INSPRITE_MODE_EXPERIENCE:String = "experience";
      
      private const GOLDOPENFLAG:String = "goldOpenFlag";
      
      private var currentInspriteMode:String;
      
      private var guwuchenggonggongji:String = Globalization.getString("worldResBattle.29");
      
      private var guwuchenggongfangyu:String = Globalization.getString("worldResBattle.30");
      
      private var huafeiyueli:String = Globalization.getString("worldResBattle.31");
      
      private var huafeijinbi:String = Globalization.getString("worldResBattle.32");
      
      private var huodezhanqi:String = Globalization.getString("worldResBattle.33");
      
      private var guwushibai:String = Globalization.getString("worldResBattle.34");
      
      private var flagStrMap:Object = {
         1:Globalization.getString("worldResBattle.36"),
         2:Globalization.getString("worldResBattle.37"),
         3:Globalization.getString("worldResBattle.38"),
         4:Globalization.getString("worldResBattle.39")
      };
      
      public function BFMediator(param1:BFModulePart)
      {
         super(NAME,param1);
         this.vc = param1;
         this.vc.showHander = this.showWindow;
         this.vc.addEventListener(BattleFieldEvent.VOTE_ATTACK,this.onVoteAttack);
         this.vc.addEventListener(BattleFieldEvent.VOTE_DEFEND,this.onVoteDefend);
         this.vc.addEventListener(BattleFieldEvent.LEAVE,this.onLeave);
         this.vc.addEventListener(BattleFieldEvent.INSPIRE_GOLD,this.onInspireGold);
         this.vc.addEventListener(BattleFieldEvent.INSPIRE_EXPERIENCE,this.onInspireExperience);
         this.vc.addEventListener(BattleFieldEvent.GOLDOPENFLAG,this.onGoldOpenFlag);
         this.vc.addEventListener(BattleFieldEvent.JOIN_CHALLENGE,this.onJoinChallenge);
      }
      
      private function onJoinChallenge(param1:BattleFieldEvent) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         if(_loc2_.isJoinChallenge)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.23")});
            return;
         }
         if(this.vc.isChallengeCDing)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.24")});
         }
         else
         {
            facade.sendNotification(NoticeConst.CS_BATTLEFIELD_JOIN_CHALLENGE);
         }
      }
      
      private function onLeave(param1:BattleFieldEvent) : void
      {
         this.sendNotification(NoticeConst.CS_BATTLEFIELD_LEAVE,this.vc.resId);
      }
      
      private function onInspireExperience(param1:BattleFieldEvent) : void
      {
         this.currentInspriteMode = this.INSPRITE_MODE_EXPERIENCE;
         if(this.checkCanInspirte())
         {
            if(MainData.getInstance().userData.experience_num >= WorldResConfigManager.inspireCostExperience * MainData.getInstance().groupData.roleModle.level)
            {
               this.sendNotification(NoticeConst.CS_BATTLEFIELD_INSPIRE,false);
            }
            else
            {
               this.vc.ui.btnGoldInspire.enabled = this.vc.ui.btnExperienceInspire.enabled = true;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldResBattle.25"),
                  "textFormat":TextFormatLib.greenbig_12px,
                  "point":new Point(70,182)
               });
            }
         }
      }
      
      private function onGoldOpenFlag(param1:BattleFieldEvent) : void
      {
         var event:BattleFieldEvent = param1;
         this.currentInspriteMode = this.GOLDOPENFLAG;
         if(this.vc.ui.btnGoldOpenFlag.enabled)
         {
            PopUpCenter.confirmWin(Globalization.getString("worldResBattle.52"),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_BATTLEFIELD_GOLDOPENFLAG);
            },null,0,true);
         }
      }
      
      private function checkCanInspirte() : Boolean
      {
         var _loc1_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         if(_loc1_.bfModel.attackLevel >= 10 && _loc1_.bfModel.defendLevel >= 10)
         {
            this.vc.ui.btnGoldInspire.enabled = this.vc.ui.btnExperienceInspire.enabled = true;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldResBattle.26"),
               "textFormat":TextFormatLib.greenbig_12px,
               "point":new Point(70,182)
            });
            return false;
         }
         return true;
      }
      
      private function onInspireGold(param1:BattleFieldEvent) : void
      {
         this.currentInspriteMode = this.INSPRITE_MODE_GOLD;
         if(this.checkCanInspirte())
         {
            if(MainData.getInstance().userData.gold_num >= WorldResConfigManager.inspireCostGold)
            {
               this.sendNotification(NoticeConst.CS_BATTLEFIELD_INSPIRE,true);
            }
            else
            {
               this.vc.ui.btnGoldInspire.enabled = this.vc.ui.btnExperienceInspire.enabled = true;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldResBattle.27"),
                  "textFormat":TextFormatLib.greenbig_12px,
                  "point":new Point(70,182)
               });
            }
         }
      }
      
      private function onVoteDefend(param1:BattleFieldEvent) : void
      {
         if(this.vc.isVoted)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.28")});
            return;
         }
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         this.sendNotification(NoticeConst.CS_BATTLEFIELD_VOTE,{
            "guildId":_loc2_.bfModel.defendForce.guildId,
            "isFlower":param1.isFlower
         });
      }
      
      private function onVoteAttack(param1:BattleFieldEvent) : void
      {
         if(this.vc.isVoted)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.28")});
            return;
         }
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         this.sendNotification(NoticeConst.CS_BATTLEFIELD_VOTE,{
            "guildId":_loc2_.bfModel.attackForce.guildId,
            "isFlower":param1.isFlower
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_LEAVE,CmdBattleFieldLeave);
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_VOTE,CmdBattleFieldVote);
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_INSPIRE,CmdBattleFieldInspire);
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_GOLDOPENFLAG,CmdBattleFieldGoldOpenFlag);
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_JOIN_CHALLENGE,CmdBattleFieldJoinChallenge);
      }
      
      private function showWindow(param1:Object) : void
      {
         checkDataAvialable(this.send);
      }
      
      private function send() : void
      {
         var _loc1_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         this.vc.setContent(_loc1_.bfModel);
      }
      
      override public function listNotificationInterests() : Array
      {
         var _loc1_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         return [NoticeConst.SC_BATTLEFIELD_LEAVE,NoticeConst.SC_BATTLEFIELD_JOIN_CHALLENGE,NoticeConst.SC_BATTLEFIELD_VOTE,NoticeConst.SC_BATTLEFIELD_INSPIRE,WRBLProxy.UPDATE_ATTACK_MEMBERS,WRBLProxy.UPDATE_DEFEND_MEMBERS,WRBLProxy.UPDATE_BUFF_MYSELF,WRBLProxy.UPDATE_FLAGS,WRBLProxy.UPDATE_VOTE,WRBLProxy.CLOSE,NoticeConst.TEAM_WAR_PLAY_END];
      }
      
      private function exit() : void
      {
         this.dis();
         this.vc.close();
         sendNotification(NoticeConst.ENTER_TOWN);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Boolean = false;
         var _loc10_:Array = null;
         var _loc11_:String = null;
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         var _loc3_:BFModel = _loc2_.bfModel;
         var _loc4_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_BATTLEFIELD_LEAVE:
               this.exit();
               break;
            case WRBLProxy.CLOSE:
               this.exit();
               break;
            case NoticeConst.TEAM_WAR_PLAY_END:
               this.exit();
               break;
            case NoticeConst.SC_BATTLEFIELD_JOIN_CHALLENGE:
               if(param1.getBody() == "cdTime")
               {
                  PopUpCenter.alertWin(Globalization.getString("worldResBattle.35"));
               }
               break;
            case NoticeConst.SC_BATTLEFIELD_VOTE:
               this.vc.isVoted = true;
               break;
            case NoticeConst.SC_BATTLEFIELD_INSPIRE:
               this.vc.startInspire(this.vc.INSPIRE_COUNTTIME);
               if(_loc4_ == "no_inspire")
               {
                  _loc5_ = this.guwushibai;
                  if(this.currentInspriteMode == this.INSPRITE_MODE_EXPERIENCE)
                  {
                     _loc5_ += StringUtil.substitute(this.huafeiyueli,WorldResConfigManager.inspireCostExperience * MainData.getInstance().groupData.roleModle.level);
                  }
                  else
                  {
                     _loc5_ += StringUtil.substitute(this.huafeijinbi,WorldResConfigManager.inspireCostGold);
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc5_,
                     "textFormat":TextFormatLib.greenbig_12px,
                     "point":new Point(70,182)
                  });
               }
               break;
            case WRBLProxy.UPDATE_ATTACK_MEMBERS:
               this.vc.setLeftBoatsContent(_loc3_.attackForce.members);
               break;
            case WRBLProxy.UPDATE_DEFEND_MEMBERS:
               this.vc.setRightBoatsContent(_loc3_.defendForce.members);
               break;
            case WRBLProxy.UPDATE_BUFF_MYSELF:
               if(this.currentInspriteMode == this.GOLDOPENFLAG)
               {
                  _loc6_ = _loc4_.flag as Array;
                  _loc7_ = this.flagStrMap[_loc6_[0]];
                  if(_loc7_)
                  {
                     _loc8_ = StringUtil.substitute(this.huodezhanqi,_loc7_);
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc8_,
                     "textFormat":TextFormatLib.greenbig_12px,
                     "point":new Point(70,182)
                  });
                  return;
               }
               if(_loc4_.isInspireSuccess)
               {
                  _loc9_ = Boolean(_loc4_.isAddAttack);
                  if(_loc9_)
                  {
                     _loc5_ = this.guwuchenggonggongji;
                  }
                  else
                  {
                     _loc5_ = this.guwuchenggongfangyu;
                  }
                  _loc10_ = _loc4_.flag as Array;
                  _loc11_ = this.flagStrMap[_loc10_[0]];
                  if(_loc11_)
                  {
                     _loc5_ += StringUtil.substitute(this.huodezhanqi,_loc11_);
                  }
                  this.vc.setADLevelMyself(_loc3_);
               }
               else
               {
                  _loc5_ = this.guwushibai;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.greenbig_12px,
                  "point":new Point(70,182)
               });
               break;
            case WRBLProxy.UPDATE_FLAGS:
               this.vc.setFlagsInfo(_loc3_);
               break;
            case WRBLProxy.UPDATE_VOTE:
               this.vc.setVoteInfo(_loc3_);
               break;
            case WRBLProxy.UPDATE_CHALLENGE_NAME:
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
      
      public function dis() : void
      {
         var _loc1_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         _loc1_.bfModel = null;
         _loc1_.stopReceive();
         facade.removeMediator(BFMediator.NAME);
         facade.removeCommand(NoticeConst.CS_BATTLEFIELD_LEAVE);
         facade.removeCommand(NoticeConst.CS_BATTLEFIELD_VOTE);
         facade.removeCommand(NoticeConst.CS_BATTLEFIELD_INSPIRE);
         facade.removeCommand(NoticeConst.CS_BATTLEFIELD_JOIN_CHALLENGE);
      }
   }
}

