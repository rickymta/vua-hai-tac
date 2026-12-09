package manlymodule.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import manlymodule.mvc.model.DataProxy;
   import manlymodule.mvc.model.ServiceProxy;
   import manlymodule.mvc.model.vo.IslandVO;
   import manlymodule.mvc.view.components.HelpComp;
   import manlymodule.mvc.view.components.RewardComp;
   import manlymodule.mvc.view.components.TrialLayerComp;
   import manlymodule.mvc.view.utils.GL;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.openModule;
   
   public class TrialLayerMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "manlymodule.mvc.view.TrialLayerMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function TrialLayerMediator(param1:TrialLayerComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.islandAll.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.islandAll.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.btnBox.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.btnBox.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.twoManlyLookHeroBtn.removeEventListener(MouseEvent.CLICK,this.openTwoManlyHandler);
         super.onRemove();
      }
      
      private function openTwoManlyHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(HelpComp.NAME,new HelpComp(this._dataProxy.dataVO.help),true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY,NoticeConst.MANLY_TRIAL,NoticeConst.REFRESH_PRO_VALUE,NoticeConst.MANLY_GOLD_TRIAL_AGAIN,NoticeConst.MANLY_BELLY_TWEENTY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY:
               if(MainData.getInstance().manlyData.manlyLv == 0)
               {
                  this.comp.senceName = "manlymodule.AllScene";
               }
               else
               {
                  this.comp.senceName = "manlymodule.NewScence";
               }
               this.comp.initUI();
               this._dataProxy.dataVO.islandNum = this.comp.islandAll.numChildren;
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.islandAll.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
               this.comp.islandAll.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
               this.comp.btnBox.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
               this.comp.btnBox.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
               this.comp.lvUpBtn.addEventListener(MouseEvent.CLICK,this.lvUpHandler);
               this.comp.twoManlyLookHeroBtn.addEventListener(MouseEvent.CLICK,this.openTwoManlyHandler);
               if(MainData.getInstance().manlyData.manlyLv > 0)
               {
                  this.comp.info([this._dataProxy.dataVO.okIslandLevel,this._dataProxy.dataVO.hpEX,this._dataProxy.dataVO.xiuluoEX]);
               }
               else
               {
                  this.comp.info([this._dataProxy.dataVO.okIslandLevel,this._dataProxy.dataVO.hpEX]);
               }
               this.comp.initIsland(this._dataProxy.dataVO.islands);
               this._updateIsland(true);
               this._updateAllBTN();
               break;
            case NoticeConst.MANLY_TRIAL:
               if(this._noteBody is Array)
               {
                  this._updateIsland(false);
                  this.comp.propertyComp.updateNums([this._dataProxy.dataVO.attackChange,this._dataProxy.dataVO.defenseChange,this._dataProxy.dataVO.hpChange,this._dataProxy.dataVO.terriorChange,this._dataProxy.dataVO.sawluChange]);
                  if(this._noteBody[1] < 3)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":this._dataProxy.dataVO.reward.shift(),
                        "textFormat":TextFormatLib.format_0x00ffed_18px
                     });
                  }
                  else
                  {
                     if(Boolean(this._noteBody[0]) && this._noteBody[1] != 5)
                     {
                        _loc2_ = this._dataProxy.dataVO.hpEX;
                        _loc3_ = 10;
                        _loc4_ = this._dataProxy.dataVO.xiuluoEX;
                        if(this._noteBody[1] == 4)
                        {
                           _loc2_ *= 10;
                           _loc3_ = 100;
                           _loc4_ *= 10;
                        }
                        _loc5_ = true;
                        if(this._dataProxy.goldTimesLast() < _loc3_)
                        {
                           _loc5_ = false;
                        }
                        PopUpCenter.addPopUp(RewardComp.NAME,new RewardComp(this._dataProxy.dataVO.win,this._dataProxy.dataVO.lose,this._noteBody[0],_loc2_,_loc5_,_loc3_,GL.MANLYMODULE17,GL.MANLYMODULE23,0,_loc4_),true,true);
                     }
                     else if(Boolean(this._noteBody[0]) && this._noteBody[1] == 5)
                     {
                        _loc6_ = 0;
                        _loc7_ = 20;
                        _loc8_ = true;
                        if(this._dataProxy.dataVO.bellyTimesLast < _loc7_)
                        {
                           _loc8_ = false;
                        }
                        PopUpCenter.addPopUp(RewardComp.NAME,new RewardComp(this._dataProxy.dataVO.win,this._dataProxy.dataVO.lose,this._noteBody[0],_loc6_,_loc8_,_loc7_,GL.MANLYMODULE29,GL.MANLYMODULE28,1),true,true);
                     }
                     this._updateAllBTN();
                  }
               }
               else
               {
                  if(int(this._noteBody) < 3)
                  {
                     this._updateAllBTN();
                  }
                  this.comp.trialPlay(this._dataProxy.dataVO.old,this._dataProxy.dataVO.fly,int(this._noteBody));
               }
               break;
            case NoticeConst.MANLY_GOLD_TRIAL_AGAIN:
               this._confirmGold(this._dataProxy.goldCost(int(this._noteBody)),int(this._noteBody));
               break;
            case NoticeConst.REFRESH_PRO_VALUE:
               this.comp.propertyComp.updateNums([this._dataProxy.dataVO.attackChange,this._dataProxy.dataVO.defenseChange,this._dataProxy.dataVO.hpChange,this._dataProxy.dataVO.terriorChange,this._dataProxy.dataVO.sawluChange]);
               break;
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.MANLY_BELLY_TWEENTY:
               if(this._dataProxy.dataVO.bellyTimesLast < 20)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("manlyBellyTweenty.1"),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
               if(MainData.getInstance().userData.belly_num < this._dataProxy.dataVO.bellyCost * 20)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":GL.BELLY_NOT,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
               }
               else
               {
                  this.comp.btns[1].enabled = false;
                  this._serviceProxy.allBellyTrial(20,this._dataProxy.dataVO.bellyCost * 20);
               }
         }
      }
      
      private function lvUpHandler(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var str:String = Globalization.getString("StrongWorldFight.21");
         PopUpCenter.alertWin(Globalization.getString("StrongWorldFight.21"),null,function okfn():void
         {
            _serviceProxy.levelUpManlySence();
         },true,true,275);
      }
      
      private function _updateIsland(param1:Boolean) : void
      {
         if(param1)
         {
            this.comp.updateIsland(this._dataProxy.dataVO.now);
         }
         else if(this._dataProxy.dataVO.now.id != this._dataProxy.dataVO.old.id)
         {
            this.comp.updateIsland(this._dataProxy.dataVO.now,this._dataProxy.dataVO.old);
            this._dataProxy.dataVO.old = this._dataProxy.dataVO.now;
         }
      }
      
      private function _updateAllBTN() : void
      {
         this.comp.updateBTN(0,this._dataProxy.dataVO.bellyTimesLast,this._dataProxy.dataVO.bellyCost);
         this.comp.updateBTN(1,this._dataProxy.dataVO.bellyTimesLast,this._dataProxy.dataVO.bellyCost * 20);
         this.comp.updateBTN(2,this._dataProxy.goldTimesLast(),this._dataProxy.goldCost());
         this.comp.updateBTN(3,this._dataProxy.goldTimesLast(),this._dataProxy.goldCost(10));
         this.comp.updateBTN(4,this._dataProxy.goldTimesLast(),this._dataProxy.goldCost(100));
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:IslandVO = null;
         var _loc2_:DisplayObject = param1.target as DisplayObject;
         switch(param1.type)
         {
            case MouseEvent.CLICK:
               switch(_loc2_.name)
               {
                  case TrialLayerComp.BTN_BELLY:
                     if(MainData.getInstance().userData.belly_num < this._dataProxy.dataVO.bellyCost)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":GL.BELLY_NOT,
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                     }
                     else
                     {
                        this.comp.btns[0].enabled = false;
                        this._serviceProxy.trial(1,this._dataProxy.dataVO.bellyCost);
                     }
                     break;
                  case TrialLayerComp.BTN_BELLY_TWEENTY:
                     if(this._dataProxy.dataVO.bellyTimesLast < 20)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("manlyBellyTweenty.1"),
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                        return;
                     }
                     if(MainData.getInstance().userData.belly_num < this._dataProxy.dataVO.bellyCost * 20)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":GL.BELLY_NOT,
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                     }
                     else
                     {
                        this.comp.btns[1].enabled = false;
                        this._serviceProxy.allBellyTrial(20,this._dataProxy.dataVO.bellyCost * 20);
                     }
                     break;
                  case TrialLayerComp.BTN_GOLD:
                     this._confirmGold(this._dataProxy.goldCost(),1);
                     break;
                  case TrialLayerComp.BTN_GOLD_ALL_1:
                     this._confirmGold(this._dataProxy.goldCost(10),10);
                     break;
                  case TrialLayerComp.BTN_GOLD_ALL_2:
                     this._confirmGold(this._dataProxy.goldCost(100),100);
                     break;
                  case TrialLayerComp.BTN_FORMATION:
                     openModule(ModuleName.module_Formation,true,null,true,true);
                     break;
                  case TrialLayerComp.BTN_PARTNER:
                     openModule(ModuleName.module_role_heroesPannel,true,null,true,true);
               }
               break;
            case MouseEvent.MOUSE_OVER:
               if(_loc2_.parent == this.comp.islandAll)
               {
                  _loc3_ = this.comp.islandAll.getChildIndex(_loc2_);
                  if(_loc3_ < this._dataProxy.dataVO.islands.length)
                  {
                     _loc4_ = this._dataProxy.dataVO.islands[_loc3_];
                     this.comp.updateTip(_loc4_.description,_loc2_ as MovieClip);
                  }
               }
               else if(_loc2_ is ImgButton)
               {
                  if(_loc2_.name == TrialLayerComp.BTN_BELLY)
                  {
                     this.comp.updateTip(GL.MANLYMODULE24 + this._dataProxy.dataVO.bellyTimesLast + "/" + this._dataProxy.dataVO.bellyTimesMax + "\n" + StringUtil.substitute(GL.MANLYMODULE25,this._dataProxy.dataVO.bellyTimesAdd,this._dataProxy.dataVO.bellyTimesMax),_loc2_);
                  }
                  else if(_loc2_.name == TrialLayerComp.BTN_BELLY_TWEENTY)
                  {
                     this.comp.updateTip(GL.MANLYMODULE24 + this._dataProxy.dataVO.bellyTimesLast + "/" + this._dataProxy.dataVO.bellyTimesMax + "\n" + StringUtil.substitute(GL.MANLYMODULE25,this._dataProxy.dataVO.bellyTimesAdd,this._dataProxy.dataVO.bellyTimesMax),_loc2_);
                  }
                  else
                  {
                     this.comp.updateTip(GL.MANLYMODULE26 + this._dataProxy.goldTimesLast() + "/" + this._dataProxy.dataVO.goldTimesMax,_loc2_);
                  }
               }
         }
         if(Boolean(this.comp) && param1.type != MouseEvent.MOUSE_OVER)
         {
            if((_loc2_.parent == this.comp.islandAll || _loc2_ is ImgButton) && param1.type != MouseEvent.MOUSE_OUT)
            {
               return;
            }
            this.comp.updateTip();
         }
      }
      
      private function _confirmGold(param1:int, param2:int) : void
      {
         var goldNum:int = param1;
         var times:int = param2;
         if(MainData.getInstance().userData.gold_num < goldNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.GOLD_NOT,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else if(times == 1)
         {
            this._confirmSwitchPOP(function():void
            {
               comp.btns[1].enabled = false;
               _serviceProxy.trial(2,goldNum);
            },this.comp,TrialLayerComp.BTN_GOLD,StringUtil.substitute(GL.MANLYMODULE14,goldNum,times),CloseNoticeFuncNode.NODE_MANLY_1);
         }
         else if(times == 10)
         {
            this._confirmSwitchPOP(function():void
            {
               comp.btns[2].enabled = false;
               _serviceProxy.allGoldTrial(goldNum,times);
            },this.comp,TrialLayerComp.BTN_GOLD_ALL_1,StringUtil.substitute(GL.MANLYMODULE14,goldNum,times),CloseNoticeFuncNode.NODE_MANLY_10);
         }
         else if(times == 100)
         {
            this._confirmSwitchPOP(function():void
            {
               comp.btns[3].enabled = false;
               _serviceProxy.allGoldTrial(goldNum,times);
            },this.comp,TrialLayerComp.BTN_GOLD_ALL_2,StringUtil.substitute(GL.MANLYMODULE14,goldNum,times),CloseNoticeFuncNode.NODE_MANLY_100);
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0, param6:Function = null) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         var noCallback:Function = param6;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,noCallback,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      public function get comp() : TrialLayerComp
      {
         return viewComponent as TrialLayerComp;
      }
      
      override public function dispose() : void
      {
         this.comp.dispose();
         super.dispose();
      }
   }
}

