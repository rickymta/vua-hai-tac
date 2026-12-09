package WorldResBattleList.ui
{
   import WorldResBattleList.events.BattleFieldEvent;
   import WorldResBattleList.mediator.WRBLMediator;
   import WorldResBattleList.proxy.WRBLGuildModel;
   import WorldResBattleList.proxy.WRBLModel;
   import WorldResBattleList.proxy.WRBLRoundModel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.worldRes.WorldResTimeTool;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   
   public class WRBLWindow extends PopUpWindow
   {
      
      public var ui:WRBLUI = null;
      
      private var rt:RealTimer = null;
      
      private var lastPart:int = -1;
      
      private const OVER_STR:String = Globalization.getString("worldResBattle.1");
      
      private var residueTimeObj:Object = new Object();
      
      private var changePartTime:Number = 0;
      
      public function WRBLWindow()
      {
         super(510,440);
         this.isLive = true;
         this.setTitleImageData(UIManager.getUISkin("title_worldResBattle").bitmapData);
         this.ui = new WRBLUI();
         addChild(this.ui);
         this.rt = new RealTimer(int.MAX_VALUE);
         this.rt.addEventListener(RealTimerEvent.RealTimer,this.onRealTimer);
         AppFacade.instance.registerMediator(new WRBLMediator(this));
      }
      
      private function onEnter(param1:BattleFieldEvent) : void
      {
         dispatchEvent(param1);
      }
      
      override public function close() : void
      {
         super.close();
         this.rt.stop();
         this.rt.reset();
      }
      
      public function startRealTimer() : void
      {
         this.rt.start();
      }
      
      public function setContent(param1:Array) : void
      {
         var _loc2_:uint = uint(WorldResTimeTool.instance.getTimePart());
         this.setRoundListContent(param1,_loc2_);
         if(_loc2_ == 2)
         {
            this.showRoundBtnJoin(0,MainData.getInstance().userData.guild_id);
         }
         if(_loc2_ == 4)
         {
            this.showRoundBtnJoin(1,MainData.getInstance().userData.guild_id);
         }
         if(_loc2_ != 2 && _loc2_ != 4)
         {
            this.hideAddRoundBtnJoin();
         }
      }
      
      public function hideAddRoundBtnJoin() : void
      {
         var _loc1_:CtrlRound = null;
         var _loc2_:uint = 0;
         while(_loc2_ < this.ui.roundListContaier.numChildren)
         {
            _loc1_ = this.ui.roundListContaier.getChildAt(_loc2_) as CtrlRound;
            if(_loc1_.visible)
            {
               _loc1_.btnEnter.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function showRoundBtnJoin(param1:uint, param2:int) : void
      {
         this.hideAddRoundBtnJoin();
         var _loc3_:CtrlRound = null;
         var _loc4_:uint = 0;
         while(_loc4_ < this.ui.roundListContaier.numChildren)
         {
            _loc3_ = this.ui.roundListContaier.getChildAt(_loc4_) as CtrlRound;
            if(_loc3_.visible && _loc3_.round == param1)
            {
               _loc3_.hideEnterWaitWatch();
               if(_loc3_.joinGuildIds.indexOf(param2) != -1)
               {
                  _loc3_.btnEnter.visible = true;
               }
               else
               {
                  _loc3_.lblWaiting.visible = false;
               }
            }
            _loc4_++;
         }
      }
      
      public function setWeek() : void
      {
         this.ui.hideAllWeekUI();
         this.ui.weekUIs[WorldResTimeTool.instance.getFightWeek()].visible = true;
      }
      
      private function showAllRoundIsWaiting() : void
      {
         var _loc1_:CtrlRound = null;
         var _loc2_:uint = 0;
         while(_loc2_ < this.ui.roundListContaier.numChildren)
         {
            _loc1_ = this.ui.roundListContaier.getChildAt(_loc2_) as CtrlRound;
            _loc1_.hideAllStateChangeAbleUI();
            _loc1_.lblWaiting.visible = true;
            _loc2_++;
         }
      }
      
      private function onRealTimer(param1:RealTimerEvent) : void
      {
         if(this.lastPart == -1)
         {
            this.setWeek();
         }
         var _loc2_:uint = uint(WorldResTimeTool.instance.getTimePart(this.residueTimeObj));
         if(this.changePartTime != 0 && this.rt.pastTime - this.changePartTime > 5000 && this.rt.pastTime - this.changePartTime < 6999)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_WORLDRES_BATTLE_INFO);
         }
         if(this.lastPart == 0 && _loc2_ == 1)
         {
            this.changePartTime = this.rt.pastTime;
         }
         if(this.lastPart == 1 && _loc2_ == 2)
         {
            this.changePartTime = this.rt.pastTime;
            this.showRoundBtnJoin(0,MainData.getInstance().userData.guild_id);
         }
         if(this.lastPart == 2 && _loc2_ == 3)
         {
            this.changePartTime = this.rt.pastTime;
            this.hideAddRoundBtnJoin();
         }
         if(this.lastPart == 3 && _loc2_ == 4)
         {
            this.changePartTime = this.rt.pastTime;
            this.showRoundBtnJoin(1,MainData.getInstance().userData.guild_id);
         }
         if(this.lastPart == 4 && _loc2_ == 5)
         {
            this.changePartTime = this.rt.pastTime;
            this.hideAddRoundBtnJoin();
         }
         if(this.lastPart == 5 && _loc2_ == 0)
         {
            this.changePartTime = this.rt.pastTime;
            this.setWeek();
         }
         this.lastPart = _loc2_;
         if(_loc2_ == 0)
         {
            this.ui.lblResidue1.text = DateTime.getYYMMSSText(this.residueTimeObj.value + WorldResTimeTool.instance.signupOverRestTime);
            this.ui.lblResidue2.text = DateTime.getYYMMSSText(this.residueTimeObj.value + WorldResTimeTool.instance.signupOverRestTime + WorldResTimeTool.instance.fightSpace);
            return;
         }
         if(_loc2_ == 1)
         {
            this.ui.lblResidue1.text = DateTime.getYYMMSSText(this.residueTimeObj.value);
            this.ui.lblResidue2.text = DateTime.getYYMMSSText(this.residueTimeObj.value + WorldResTimeTool.instance.fightSpace);
            return;
         }
         if(_loc2_ == 2)
         {
            this.ui.lblResidue1.text = this.OVER_STR;
            this.ui.lblResidue2.text = DateTime.getYYMMSSText(this.residueTimeObj.value + WorldResTimeTool.instance.fightOverRestTime);
            return;
         }
         if(_loc2_ == 3)
         {
            this.ui.lblResidue1.text = this.OVER_STR;
            this.ui.lblResidue2.text = DateTime.getYYMMSSText(this.residueTimeObj.value);
         }
         if(_loc2_ == 4 || _loc2_ == 5)
         {
            this.ui.lblResidue1.text = this.ui.lblResidue2.text = this.OVER_STR;
         }
      }
      
      public function AddNewItem(param1:uint) : void
      {
         var _loc2_:CtrlRound = null;
         var _loc3_:uint = 0;
         while(_loc3_ < param1)
         {
            _loc2_ = new CtrlRound();
            _loc2_.visible = false;
            _loc2_.hideAllStateChangeAbleUI();
            _loc2_.btnEnter.addEventListener(MouseEvent.CLICK,this.onBtnEnterClick);
            this.ui.roundListContaier.addChild(_loc2_);
            _loc2_.y = this.ui.roundListContaier.height + 5;
            _loc3_++;
         }
      }
      
      private function onBtnEnterClick(param1:MouseEvent) : void
      {
         dispatchEvent(new BattleFieldEvent(BattleFieldEvent.ENTER,((param1.target as DisplayObject).parent as CtrlRound).resId));
      }
      
      private function getRoundCount(param1:Array) : uint
      {
         var _loc3_:WRBLModel = null;
         var _loc2_:uint = 0;
         for each(_loc3_ in param1)
         {
            _loc2_ += _loc3_.battleRoundArray.length;
         }
         return _loc2_;
      }
      
      private function hideAllCtrlRound() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.ui.roundListContaier.numChildren)
         {
            this.ui.roundListContaier.getChildAt(_loc1_).visible = false;
            _loc1_++;
         }
      }
      
      private function creatNewCtrlRounds(param1:int) : void
      {
         if(param1 > 0)
         {
            this.AddNewItem(param1);
         }
      }
      
      private function setRoundListContent(param1:Array, param2:int) : void
      {
         var _loc4_:CtrlRound = null;
         var _loc5_:WRBLRoundModel = null;
         var _loc7_:WRBLModel = null;
         this.hideAllCtrlRound();
         this.creatNewCtrlRounds(this.getRoundCount(param1) - this.ui.roundListContaier.numChildren);
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         for each(_loc7_ in param1)
         {
            _loc5_ = _loc7_.battleRoundArray[0];
            _loc4_ = this.ui.roundListContaier.getChildAt(_loc3_) as CtrlRound;
            _loc4_.round = 0;
            _loc4_.resId = _loc7_.resId;
            _loc4_.setJoinGuildIds(_loc5_.attackForce.id,_loc5_.defendForce.id);
            _loc4_.recordId = _loc5_.replay;
            _loc4_.lblWaiting.visible = true;
            _loc4_.lblResLevel.text = "Lv." + _loc7_.resLv;
            _loc4_.lblResName.text = _loc7_.resName;
            _loc4_.visible = true;
            _loc4_.hideAllStateChangeAbleUI();
            _loc4_.vs1.visible = true;
            _loc4_.vs2.visible = false;
            _loc4_.shouFangLeft.visible = false;
            _loc4_.gongFangLeft.visible = true;
            _loc4_.shouFangRight.visible = true;
            _loc4_.gongFangRight.visible = false;
            if(this.isOver(_loc5_))
            {
               _loc6_ = 1;
               this.setOverRoundContent(_loc4_,_loc5_);
            }
            else
            {
               _loc6_ = 0;
               this.setRoundTypeInfo(_loc5_.attackForce,_loc5_.defendForce,_loc4_);
               _loc4_.vs1VsIco.visible = true;
               if(param2 == 1)
               {
                  _loc4_.lblWaiting.visible = true;
               }
               if(param2 == 2)
               {
                  _loc4_.btnEnter.visible = true;
               }
            }
            _loc3_++;
            if(_loc7_.battleRoundArray.length == 2)
            {
               _loc5_ = _loc7_.battleRoundArray[1];
               _loc4_ = this.ui.roundListContaier.getChildAt(_loc3_) as CtrlRound;
               _loc4_.round = 1;
               _loc4_.resId = _loc7_.resId;
               _loc4_.recordId = _loc5_.replay;
               _loc4_.setJoinGuildIds(_loc5_.attackForce.id,_loc5_.defendForce.id);
               _loc4_.lblWaiting.visible = true;
               _loc4_.lblResLevel.text = "Lv." + _loc7_.resLv;
               _loc4_.lblResName.text = _loc7_.resName;
               _loc4_.visible = true;
               _loc4_.hideAllStateChangeAbleUI();
               _loc4_.vs1.visible = true;
               _loc4_.vs2.visible = false;
               _loc4_.shouFangLeft.visible = false;
               _loc4_.gongFangLeft.visible = true;
               _loc4_.shouFangRight.visible = true;
               _loc4_.gongFangRight.visible = false;
               if(_loc6_ == 1)
               {
                  if(this.isOver(_loc5_))
                  {
                     this.setOverRoundContent(_loc4_,_loc5_);
                     _loc4_.vs1.visible = true;
                  }
                  else
                  {
                     this.setRoundTypeInfo(_loc5_.attackForce,_loc5_.defendForce,_loc4_);
                     _loc4_.vs1.visible = true;
                     _loc4_.vs1VsIco.visible = true;
                     if(param2 == 1 || param2 == 2 || param2 == 3)
                     {
                        _loc4_.lblWaiting.visible = true;
                     }
                     if(param2 == 4)
                     {
                        _loc4_.btnEnter.visible = true;
                     }
                  }
               }
               else
               {
                  _loc4_.lblVs2Level.text = "Lv." + _loc5_.attackForce.level;
                  _loc4_.lblVs2Name.text = _loc5_.attackForce.name;
                  _loc4_.vs2.visible = true;
                  _loc4_.vs1.visible = false;
                  _loc4_.lblWaiting.visible = true;
               }
               _loc3_++;
            }
         }
         this.ui.lblZanwugonghuiziyuanzhan.visible = _loc3_ == 0;
      }
      
      private function setOverRoundContent(param1:CtrlRound, param2:WRBLRoundModel) : void
      {
         if(param2.isAttackForceWin)
         {
            this.setRoundTypeInfo(param2.attackForce,param2.defendForce,param1,param2.isAttackForceWin);
         }
         else
         {
            this.setRoundTypeInfo(param2.defendForce,param2.attackForce,param1,param2.isAttackForceWin);
         }
         param1.lblWin.visible = true;
         param1.lblWatchRecordContainer.visible = true;
      }
      
      private function setRoundTypeInfo(param1:WRBLGuildModel, param2:WRBLGuildModel, param3:CtrlRound, param4:Boolean = true) : void
      {
         param3.lblVs1LeftLevel.text = "Lv." + param1.level;
         param3.lblVs1LeftName.text = param1.name;
         param3.lblVs1RightLevel.text = "Lv." + param2.level;
         param3.lblVs1RightName.text = param2.name;
         if(param4)
         {
            param3.shouFangLeft.visible = true;
            param3.gongFangLeft.visible = false;
            param3.shouFangRight.visible = false;
            param3.gongFangRight.visible = true;
         }
      }
      
      private function isOver(param1:WRBLRoundModel) : Boolean
      {
         return param1.replay != 0;
      }
   }
}

