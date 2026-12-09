package game.modules.groupwar.warinfo.controller
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.groupwar.GroupWarData;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.warinfo.model.DataProxy;
   import game.modules.groupwar.warinfo.model.vo.ClearingVO;
   import game.modules.groupwar.warinfo.model.vo.ReportVO;
   import game.modules.groupwar.warinfo.view.WarInfoMediator;
   import game.modules.groupwar.warinfo.view.components.WarInfoComp;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.VectorUtilities;
   import util.time.TimeManager;
   
   public class ModelCommonCommand extends SimpleCommand implements ICommand
   {
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function ModelCommonCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc3_:ReportVO = null;
         var _loc4_:Boolean = false;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.GROUP_WAR_USER:
               for(_loc2_ in this._noteBody)
               {
                  this._dataProxy.userVO[_loc2_] = this._noteBody[_loc2_];
               }
               if(this._dataProxy.userVO.groupId == 1)
               {
                  this._dataProxy.userVO.isGroupA = true;
               }
               this._setMyWinStreak(this._dataProxy.userVO.winStreak);
               this._dataProxy.userVO.isFirst = this._dataProxy.userVO.extra.info.isFirst;
               this._dataProxy.userVO.topN = this._dataProxy.userVO.extra.topN;
               this._dataProxy.userVO.canJoinTime *= 1000;
               this._dataProxy.userVO.readyTime *= 1000;
               if(this._dataProxy.userVO.canJoinTime > this._dataProxy.userVO.readyTime && this._dataProxy.userVO.canJoinTime > TimeManager.getInstance().getTime())
               {
                  this._changeMyState(2,Globalization.getString(GL.JOIN_CD_TIP),this._dataProxy.userVO.canJoinTime);
               }
               else if(this._dataProxy.userVO.readyTime > TimeManager.getInstance().getTime())
               {
                  this._changeMyState(3,Globalization.getString(GL.READY_JOIN_CD_TIP),this._dataProxy.userVO.readyTime);
               }
               else
               {
                  this._changeMyState(0,"");
               }
               if(Boolean(this._dataProxy.userVO.canInspreTime) && this._dataProxy.userVO.canInspreTime * 1000 > TimeManager.getInstance().getTime())
               {
                  this._setInspireEXPCD(this._dataProxy.userVO.canInspreTime * 1000);
               }
               this._comp.setAttackAndDefence(String(this._dataProxy.userVO.attackLevel));
               this._comp.setAttackAndDefence(String(this._dataProxy.userVO.defendLevel),1);
               this._comp.top.updateTop(this._dataProxy.userVO.topN);
               this._setAttr({
                  "honour":this._dataProxy.userVO.extra.info.honour,
                  "score":this._dataProxy.userVO.extra.info.score,
                  "gold":0,
                  "experience":0
               });
               this._dataProxy.userVO.resource = this._dataProxy.userVO.extra.info.resource;
               this._comp.setMyGetResNum(String(this._dataProxy.userVO.resource));
               if(GroupWarData.auto)
               {
                  this._comp.autoCheckBox.isCheck = true;
               }
               break;
            case NoticeConst.GROUP_WAR_INFO:
               for(_loc2_ in this._noteBody)
               {
                  this._dataProxy.infoVO[_loc2_] = this._noteBody[_loc2_];
               }
               if(this._dataProxy.userVO.groupId == this._dataProxy.infoVO.attackerGroupID)
               {
                  this._dataProxy.userVO.isAttack = true;
               }
               sendNotification(NoticeConst.GROUP_WAR_IS_ATTACK,this._dataProxy.userVO.isAttack);
               this._initOurAndOpp();
               this._setOurAndOpp();
               this._comp.setInspireTip(0,StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_EXP_TIP),this._dataProxy.infoVO.encourageNeedEexperience * MainData.getInstance().groupData.roleModle.level));
               this._comp.setInspireTip(1,StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_GOLD_TIP),this._dataProxy.infoVO.encourageNeedGold));
               this._dataProxy.infoVO.startTime = this._dataProxy.infoVO.endTime - this._dataProxy.infoVO.duration + this._dataProxy.infoVO.readyTime;
               if(TimeManager.getInstance().getTime() < this._dataProxy.infoVO.startTime)
               {
                  this._comp.addStartCD();
                  this._dataProxy.infoVO.startCD[0] = TimeManager.getInstance().getTime();
                  this._dataProxy.infoVO.startCD[1] = this._dataProxy.infoVO.startTime;
               }
               else
               {
                  this._dataProxy.infoVO.endCD[0] = TimeManager.getInstance().getTime();
                  this._dataProxy.infoVO.endCD[1] = this._dataProxy.infoVO.endTime;
               }
               this._comp.report.max = this._dataProxy.infoVO.reportMax;
               if(GroupWarData.reports)
               {
                  this._comp.report.setOldALLReport(GroupWarData.reports,MainData.getInstance().userData.uid);
               }
               this._comp.setJoinCDBTNTip(StringUtil.substitute(Globalization.getString(GL.REMOVE_JOIN_CD_TIP),this._dataProxy.infoVO.joinCDGold,this._dataProxy.infoVO.joinCDGoldIncrease));
               this._comp.setAutoTip(Boolean(MainData.getInstance().userData.vip >= this._dataProxy.infoVO.autoNeedVip),this._dataProxy.infoVO.autoType);
               break;
            case NoticeConst.GROUP_WAR_TOP:
               this._dataProxy.userVO.topN = this._noteBody as Array;
               this._comp.top.updateTop(this._dataProxy.userVO.topN);
               break;
            case NoticeConst.GROUP_WAR_ATTR:
               if(this._noteBody[1])
               {
                  this._noteBody[1] = Boolean(this._comp.stage);
               }
               this._setAttr(this._noteBody[0],this._noteBody[1]);
               break;
            case NoticeConst.GROUP_WAR_RESOURCE:
               if(this._noteBody is Array)
               {
                  if(this._dataProxy.infoVO.attackerResource < this._noteBody[0])
                  {
                     _loc4_ = true;
                  }
                  this._dataProxy.infoVO.attackerResource = this._noteBody[0];
                  this._dataProxy.infoVO.defenderResource = this._noteBody[1];
                  this._setOurAndOpp(16777215,_loc4_);
               }
               else if(this._noteBody)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString(GL.PLUNDERING_RESOURCES),"1"),
                     "textFormat":TextFormatLib.format_0x00FF00_14px,
                     "runTime":0.5,
                     "delay":3,
                     "queue":true,
                     "offsetY":-5
                  });
                  ++this._dataProxy.userVO.resource;
                  this._comp.setMyGetResNum(String(this._dataProxy.userVO.resource));
               }
               break;
            case NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK:
               this._dataProxy.infoVO.joinCD[1] = 0;
               this._comp.countdownLabel[1].text = "";
               this._changeMyState(0,"");
               break;
            case NoticeConst.GROUP_WAR_MY_STATE:
               this._changeMyState(int(this._noteBody[0]),this._noteBody[1],Number(this._noteBody[2]));
               break;
            case NoticeConst.GROUP_WAR_ENCOURAGE_CD:
               this._setInspireEXPCD(Number(this._noteBody));
               break;
            case NoticeConst.GROUP_WAR_ATTACK_DEFENCE:
               this._comp.setAttackAndDefence(String(this._dataProxy.userVO.attackLevel));
               this._comp.setAttackAndDefence(String(this._dataProxy.userVO.defendLevel),1);
               break;
            case NoticeConst.GROUP_WAR_REPORT:
               _loc3_ = new ReportVO();
               for(_loc2_ in this._noteBody)
               {
                  _loc3_[_loc2_] = this._noteBody[_loc2_];
               }
               if(_loc3_.brid)
               {
                  if(GroupWarData.reports == null)
                  {
                     GroupWarData.reports = new Vector.<ReportVO>();
                  }
                  GroupWarData.reports[GroupWarData.reports.length] = _loc3_;
                  if(GroupWarData.reports.length > this._dataProxy.infoVO.reportMax * 2)
                  {
                     GroupWarData.reports.splice(0,this._dataProxy.infoVO.reportMax);
                  }
                  this._comp.report.setReport(_loc3_,MainData.getInstance().userData.uid);
               }
               if(this._comp.stage)
               {
                  this._winStreak(_loc3_);
               }
               if(_loc3_.winnerId == MainData.getInstance().userData.uid)
               {
                  this._setMyWinStreak(_loc3_.winStreak);
               }
               if(_loc3_.loserId == MainData.getInstance().userData.uid)
               {
                  this._setMyWinStreak(0);
               }
               break;
            case NoticeConst.GROUP_WAR_CLEARING:
               this._comp.setClearing(this._noteBody as ClearingVO);
               this._comp.myHonorNum.text = "[" + this._dataProxy.userVO.honour + "]";
         }
      }
      
      private function _setInspireEXPCD(param1:Number = 0) : void
      {
         this._comp.setInspireEXPEnabled(false);
         this._dataProxy.infoVO.encourageCD[0] = TimeManager.getInstance().getTime();
         if(param1)
         {
            this._dataProxy.infoVO.encourageCD[1] = param1;
         }
         else
         {
            this._dataProxy.infoVO.encourageCD[1] = this._dataProxy.infoVO.encourageCD[0] + this._dataProxy.infoVO.encourageCDTime;
         }
      }
      
      private function _changeMyState(param1:int, param2:String = null, param3:Number = 0) : void
      {
         this._dataProxy.infoVO.myState = param1;
         this._comp.setMyState(this._dataProxy.infoVO.myState);
         if(param1 == 2)
         {
            this._dataProxy.infoVO.joinCD[0] = TimeManager.getInstance().getTime();
            if(param3)
            {
               this._dataProxy.infoVO.joinCD[1] = param3;
            }
            else
            {
               this._dataProxy.infoVO.joinCD[1] = this._dataProxy.infoVO.joinCD[0] + this._dataProxy.infoVO.joinCDTime;
            }
         }
         else if(param1 == 3)
         {
            this._dataProxy.infoVO.readyJoinCD[0] = TimeManager.getInstance().getTime();
            this._dataProxy.infoVO.readyJoinCD[1] = param3;
         }
         if(param2 != null)
         {
            sendNotification(NoticeConst.GROUP_WAR_PORTAL_STATE,param2);
         }
      }
      
      private function _initOurAndOpp() : void
      {
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Point = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:Vector.<String> = null;
         var _loc15_:Vector.<String> = null;
         var _loc1_:Point = new Point(0,0);
         var _loc2_:Point = new Point(250,0);
         var _loc3_:Point = new Point(52,36);
         var _loc4_:Point = new Point(43,36);
         var _loc5_:Point = new Point(32,60);
         var _loc6_:Point = new Point(26,60);
         var _loc7_:Point = new Point(4,109);
         var _loc16_:Array = [TextureName.GROUP_A_ICON,TextureName.GROUP_A_BAR,TextureName.GROUP_A_JOIN];
         var _loc17_:Array = [TextureName.GROUP_B_ICON,TextureName.GROUP_B_BAR,TextureName.GROUP_B_JOIN];
         if(this._dataProxy.userVO.isGroupA)
         {
            _loc14_ = VectorUtilities.getFixedString(_loc16_);
            _loc15_ = VectorUtilities.getFixedString(_loc17_);
            _loc8_ = _loc3_;
            _loc9_ = _loc4_;
            _loc10_ = _loc5_;
            _loc11_ = _loc6_;
         }
         else
         {
            _loc14_ = VectorUtilities.getFixedString(_loc17_);
            _loc15_ = VectorUtilities.getFixedString(_loc16_);
            _loc8_ = _loc4_;
            _loc9_ = _loc3_;
            _loc10_ = _loc6_;
            _loc11_ = _loc5_;
         }
         if(this._dataProxy.userVO.isAttack)
         {
            _loc12_ = TextureName.ATTACK_TITLE;
            _loc13_ = TextureName.DEFENCE_TITLE;
         }
         else
         {
            _loc12_ = TextureName.DEFENCE_TITLE;
            _loc13_ = TextureName.ATTACK_TITLE;
         }
         this._comp.createWarLogoResource(_loc1_,_loc14_[0],_loc12_,_loc8_,_loc10_,_loc7_);
         this._comp.createWarLogoResource(_loc2_,_loc15_[0],_loc13_,_loc9_,_loc11_,_loc7_);
         this._comp.createVS(_loc14_[1],_loc15_[1]);
         if(this._dataProxy.userVO.isFirst == 1)
         {
            this._comp.playOnce(_loc14_[2],-80);
         }
      }
      
      private function _setOurAndOpp(param1:Object = null, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this._dataProxy.userVO.isAttack)
         {
            _loc4_ = this._dataProxy.infoVO.attackerResource;
            _loc5_ = this._dataProxy.infoVO.defenderResource;
            _loc3_ = param2;
         }
         else
         {
            _loc4_ = this._dataProxy.infoVO.defenderResource;
            _loc5_ = this._dataProxy.infoVO.attackerResource;
            _loc3_ = !param2;
         }
         this._comp.setResourceNum(0,String(_loc4_));
         this._comp.setResourceNum(1,String(_loc5_));
         this._comp.changeVS(_loc4_,_loc5_,this._dataProxy.infoVO.maxResource,param1,_loc3_);
      }
      
      private function _winStreak(param1:ReportVO) : void
      {
         var _loc3_:* = 0;
         var _loc6_:Array = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc2_:TextFormat = TextFormatLib.RED_24;
         var _loc4_:String = "";
         var _loc5_:String = "";
         if(Boolean(param1.winStreak) && Boolean(param1.winStreak < 5) && param1.winnerId == MainData.getInstance().userData.uid)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString(GL.GROUPWAR + String(21 + param1.winStreak)),
               "textFormat":TextFormatLib.RED_22,
               "runTime":0.5,
               "delay":3,
               "queue":true,
               "offsetY":-5
            });
         }
         if(param1.winStreak > 4 && param1.winnerType == 0)
         {
            _loc3_ = int(this._dataProxy.infoVO.winStreak.length - 1);
            while(_loc3_ > -1)
            {
               if(param1.winStreak == int(this._dataProxy.infoVO.winStreak[_loc3_][0]))
               {
                  _loc6_ = this._dataProxy.infoVO.winStreak[_loc3_][3].split(",");
                  _loc7_ = "<font color=\'" + _loc6_[1] + "\'>" + param1.winnerName + "</font>";
                  _loc4_ = "<font color=\'" + _loc6_[0] + "\'>" + String(this._dataProxy.infoVO.winStreak[_loc3_][1]).replace(/\{0\}/g,_loc7_) + "</font>";
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc4_,
                     "textFormat":_loc2_,
                     "runTime":0.5,
                     "delay":3,
                     "queue":true,
                     "offsetY":-5
                  });
                  break;
               }
               _loc3_--;
            }
         }
         if(param1.terminalStreak > 4 && param1.loserType == 0)
         {
            _loc3_ = int(this._dataProxy.infoVO.winStreak.length - 1);
            while(_loc3_ > -1)
            {
               if(param1.terminalStreak >= int(this._dataProxy.infoVO.winStreak[_loc3_][0]))
               {
                  _loc6_ = this._dataProxy.infoVO.winStreak[_loc3_][3].split(",");
                  _loc7_ = "<font color=\'" + _loc6_[1] + "\'>" + param1.winnerName + "</font>";
                  _loc8_ = "<font color=\'" + _loc6_[1] + "\'>" + param1.loserName + "</font>";
                  _loc5_ = "<font color=\'" + _loc6_[0] + "\'>" + String(this._dataProxy.infoVO.winStreak[_loc3_][2]).replace(/\{0\}/g,_loc7_).replace(/\{1\}/g,_loc8_).replace(/\{2\}/g,param1.terminalStreak) + "</font>";
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc5_,
                     "textFormat":_loc2_,
                     "runTime":0.5,
                     "delay":3,
                     "queue":true,
                     "offsetY":-5
                  });
                  break;
               }
               _loc3_--;
            }
         }
      }
      
      private function _setAttr(param1:Object, param2:Boolean = false) : void
      {
         this._dataProxy.updateRelevantData(param1,param2);
         if(param1.score != null)
         {
            this._comp.top.setMyScore(this._dataProxy.userVO.score);
         }
         if(param1.honour != null)
         {
            this._comp.myHonorNum.text = "[" + this._dataProxy.userVO.honour + "]";
         }
         if(param1.experience != null)
         {
            this._comp.setUserAttr(0,MainData.getInstance().userData.experience_num);
         }
         if(param1.gold != null)
         {
            this._comp.setUserAttr(1,MainData.getInstance().userData.gold_num);
         }
      }
      
      private function _setMyWinStreak(param1:int) : void
      {
         this._dataProxy.userVO.winStreak = param1;
         this._comp.myWinStreakNum.text = "[" + String(this._dataProxy.userVO.winStreak) + "]";
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      private function get _comp() : WarInfoComp
      {
         return facade.retrieveMediator(WarInfoMediator.NAME).getViewComponent() as WarInfoComp;
      }
   }
}

