package modules.activeStatistics.mediator
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.modules.SailBoatCabinTabLib;
   import game.modules.getPrize.GetPrizeUI;
   import game.modules.getPrize.GetPrizeWindow;
   import game.modules.task.model.TaskTools;
   import game.modules.task.model.TeamTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import modules.activeStatistics.proxy.ActiveStatisticsProxy;
   import modules.activeStatistics.view.ActiveItem;
   import modules.activeStatistics.view.ActiveStatisticsWindow;
   import modules.activeStatistics.view.ActiveType;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ActiveStatisticsMediator extends PirateMediator
   {
      
      public static const NAME:String = "ActiveStatisticsMediator";
      
      public static const SET_KEY:String = "ActiveStatisticsLock";
      
      private var itemH:int = 30;
      
      private var win:GetPrizeWindow = new GetPrizeWindow();
      
      private var boxMcArr:Array;
      
      private var boxLockArr:Array;
      
      private var boxLblArr:Array;
      
      private var boxArrowArr:Array;
      
      private var boxStar:Array;
      
      private var point:int;
      
      private var prized_num:int;
      
      private var arr:Array = [1,2,4,8,16];
      
      private var _comnProxy:CommonProxy;
      
      public function ActiveStatisticsMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this.getView().mc1.addEventListener(MouseEvent.ROLL_OVER,this.mcOver);
         this.getView().mc1.addEventListener(MouseEvent.ROLL_OUT,this.mcOut);
         this.getView().mc1.addEventListener(MouseEvent.CLICK,this.mcClick);
         this.getView().mc2.addEventListener(MouseEvent.ROLL_OVER,this.mcOver);
         this.getView().mc2.addEventListener(MouseEvent.ROLL_OUT,this.mcOut);
         this.getView().mc2.addEventListener(MouseEvent.CLICK,this.mcClick);
         this.getView().mc3.addEventListener(MouseEvent.ROLL_OVER,this.mcOver);
         this.getView().mc3.addEventListener(MouseEvent.ROLL_OUT,this.mcOut);
         this.getView().mc3.addEventListener(MouseEvent.CLICK,this.mcClick);
         this.getView().mc4.addEventListener(MouseEvent.ROLL_OVER,this.mcOver);
         this.getView().mc4.addEventListener(MouseEvent.ROLL_OUT,this.mcOut);
         this.getView().mc4.addEventListener(MouseEvent.CLICK,this.mcClick);
         this.getView().mc5.addEventListener(MouseEvent.ROLL_OVER,this.mcOver);
         this.getView().mc5.addEventListener(MouseEvent.ROLL_OUT,this.mcOut);
         this.getView().mc5.addEventListener(MouseEvent.CLICK,this.mcClick);
         this.getView().lock5.addEventListener(MouseEvent.CLICK,this.lockClick);
         this.boxMcArr = [this.getView().mc1,this.getView().mc2,this.getView().mc3,this.getView().mc4,this.getView().mc5];
         this.boxLockArr = [null,null,null,null,this.getView().lock5];
         this.boxLblArr = [this.getView().lblValue1,this.getView().lblValue2,this.getView().lblValue3,this.getView().lblValue4,this.getView().lblValue5];
         this.boxArrowArr = [null,this.getView().arrow1,this.getView().arrow2,this.getView().arrow3,this.getView().arrow4];
         this.boxStar = [this.getView().astar1,this.getView().astar2,this.getView().astar3,this.getView().astar4,this.getView().astar5];
         this.getView().mc1["id"] = 1001;
         this.getView().mc2["id"] = 1002;
         this.getView().mc3["id"] = 1003;
         this.getView().mc4["id"] = 1004;
         this.getView().mc5["id"] = 1005;
         this.getView().mc1["state"] = 1;
         this.getView().mc2["state"] = 1;
         this.getView().mc3["state"] = 1;
         this.getView().mc4["state"] = 1;
         this.getView().mc5["state"] = 1;
         this.outMc(this.getView().mc1);
         this.outMc(this.getView().mc2);
         this.outMc(this.getView().mc3);
         this.outMc(this.getView().mc4);
         this.outMc(this.getView().mc5);
         this._comnProxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         this.checkShow();
         this.setLockConfig();
      }
      
      private function getPrizeXmlByID(param1:int) : XML
      {
         var xml:XML = null;
         var id:int = param1;
         xml = XmlManager.activePrize.elements().(@ID == id)[0] as XML;
         return xml;
      }
      
      private function saveLockConfig(param1:Array) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":ActiveStatisticsMediator.SET_KEY,
            "value":param1,
            "isSave":true
         });
      }
      
      private function checkShow() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = int(this.boxMcArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = int(this.boxMcArr[_loc2_].id);
            if(null == this.getPrizeXmlByID(_loc3_))
            {
               this.boxMcArr[_loc2_].visible = false;
               if(this.boxLockArr[_loc2_])
               {
                  this.boxLockArr[_loc2_].visible = false;
               }
               this.boxLblArr[_loc2_].visible = false;
               if(this.boxArrowArr[_loc2_])
               {
                  this.boxArrowArr[_loc2_].visible = false;
               }
               this.boxStar[_loc2_].visible = false;
            }
            else
            {
               this.boxMcArr[_loc2_].visible = true;
               if(this.boxLockArr[_loc2_])
               {
                  this.boxLockArr[_loc2_].visible = true;
               }
               this.boxLblArr[_loc2_].visible = true;
               if(this.boxArrowArr[_loc2_])
               {
                  this.boxArrowArr[_loc2_].visible = true;
               }
               this.boxStar[_loc2_].visible = true;
            }
            _loc2_++;
         }
      }
      
      private function setLockConfig() : void
      {
         var _loc3_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Array = this._comnProxy.userConfigDic[ActiveStatisticsMediator.SET_KEY] as Array || [];
         var _loc2_:int = 0;
         if(_loc1_.length < this.boxMcArr.length)
         {
            _loc2_ = 0;
            while(_loc2_ < this.boxMcArr.length)
            {
               _loc1_[_loc2_] = true;
               _loc2_++;
            }
         }
         _loc2_ = 0;
         while(_loc2_ < this.boxMcArr.length)
         {
            _loc3_ = int(this.boxMcArr[_loc2_].id);
            _loc4_ = this.getPrizeXmlByID(_loc3_);
            _loc5_ = int(_loc4_.@level);
            _loc6_ = int(MainData.getInstance().groupData.roleModle.level);
            _loc1_[_loc2_] = _loc4_ && _loc5_ && (_loc5_ > _loc6_ || _loc1_[_loc2_]);
            _loc2_++;
         }
         this.saveLockConfig(_loc1_);
         _loc2_ = 0;
         while(_loc2_ < this.boxMcArr.length)
         {
            this.checkLock(_loc2_);
            _loc2_++;
         }
      }
      
      override public function onRegister() : void
      {
         this.win.addEventListener(GetPrizeUI.GET_PRIZE,this.getPrizeHandler);
      }
      
      override public function onRemove() : void
      {
         this.win.removeEventListener(GetPrizeUI.GET_PRIZE,this.getPrizeHandler);
      }
      
      private function getPrizeHandler(param1:Event) : void
      {
         this.win.close();
         sendNotification(NoticeConst.CS_ACTIVE_FETCHPRIZE);
      }
      
      private function mcOver(param1:Event) : void
      {
         this.overMc(param1.currentTarget as MovieClip);
      }
      
      private function mcOut(param1:Event) : void
      {
         this.outMc(param1.currentTarget as MovieClip);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ACTIVE_FETCHPRIZE,NoticeConst.SC_ACTIVE_GETACTIVEINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_ACTIVE_FETCHPRIZE:
               _loc2_ = int(param1.getBody());
               this.prized_num = this.arr[_loc2_] | this.prized_num;
               this.updateBox(this.prized_num);
               break;
            case NoticeConst.SC_ACTIVE_GETACTIVEINFO:
               this.updateAll(param1.getBody());
         }
      }
      
      private function updateBox(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:MovieClip = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         this.prized_num = param1;
         var _loc3_:int = int(this.boxMcArr.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = Boolean(param1 & this.arr[_loc4_]);
            _loc5_ = this.boxMcArr[_loc4_];
            _loc6_ = this.getPrizeXmlByID(_loc5_.id);
            this.boxLblArr[_loc4_].text = _loc6_.@integral;
            _loc7_ = int(_loc6_.@integral);
            if(!this.checkLock(_loc4_))
            {
               if(_loc2_)
               {
                  _loc5_["state"] = 2;
               }
               else
               {
                  _loc5_["state"] = this.point >= _loc7_ ? 3 : 1;
               }
               this.outMc(_loc5_);
            }
            _loc4_++;
         }
      }
      
      private function checkLock(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Array = this._comnProxy.userConfigDic[ActiveStatisticsMediator.SET_KEY] as Array;
         if(Boolean(_loc3_) && _loc3_.length > param1)
         {
            _loc2_ = Boolean(_loc3_[param1]);
         }
         this.setLock(param1,_loc2_);
         return _loc2_;
      }
      
      private function setLock(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = int(this.boxMcArr[param1].id);
         if(null == this.getPrizeXmlByID(_loc3_) || param1 >= this.boxLockArr.length)
         {
            return;
         }
         var _loc4_:MovieClip = this.boxMcArr[param1] as MovieClip;
         var _loc5_:MovieClip = this.boxLockArr[param1] as MovieClip;
         if((Boolean(_loc5_)) && Boolean(_loc4_))
         {
            _loc5_.visible = param2;
            if(param2)
            {
               _loc5_.gotoAndPlay(1);
            }
            else
            {
               _loc5_.stop();
            }
            _loc4_.visible = !param2;
            if(param2)
            {
               _loc4_.stop();
            }
         }
      }
      
      public function updateAll(param1:Object) : void
      {
         this.getView().lblIValue.text = param1.point;
         this.point = param1.point;
         this.updateList(param1);
         this.updateBox(param1.prized_num);
      }
      
      private function mcClick(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc3_:int = int(_loc2_["id"]);
         ActiveStatisticsProxy.lastPrizeID = _loc3_;
         ActiveStatisticsProxy.lastPrizePos = this.boxMcArr.indexOf(_loc2_);
         var _loc4_:Boolean = _loc2_.state == 3;
         PopUpCenter.addPopUp("ActiveStatistics___",this.win,true);
         var _loc5_:XML = this.getPrizeXmlByID(_loc3_);
         var _loc6_:Array = String(_loc5_.@itemid) == "" ? [] : String(_loc5_.@itemid).split(",");
         var _loc7_:int = int(MainData.getInstance().groupData.roleModle.level);
         this.win.setBoxPrizeInfo({
            "belly":int(_loc5_.@belly) * _loc7_,
            "gold":int(_loc5_.@gold),
            "exp":int(_loc5_.@exp) * _loc7_,
            "renown":int(_loc5_.@prestige),
            "itemId":_loc6_,
            "needStar":int(_loc5_.@integral)
         },this.point,_loc4_);
      }
      
      public function lockClick(param1:MouseEvent) : void
      {
         var boxKey:String;
         var index:int = 0;
         var okFun:Function = null;
         var event:MouseEvent = param1;
         okFun = function():void
         {
            var _loc1_:Array = _comnProxy.userConfigDic[ActiveStatisticsMediator.SET_KEY] as Array;
            _loc1_[index] = false;
            saveLockConfig(_loc1_);
            sendNotification(NoticeConst.CS_ACTIVE_GETACTIVEINFO);
         };
         var lockMc:MovieClip = event.currentTarget as MovieClip;
         index = this.boxLockArr.indexOf(lockMc);
         var id:int = int(this.boxMcArr[index]["id"]);
         var xml:XML = this.getPrizeXmlByID(id);
         var level:int = int(xml.@level);
         var playerLevel:int = int(MainData.getInstance().groupData.roleModle.level);
         if(level > playerLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("active.1"),level),
               "textFormat":TextFormatLib.red_14px
            });
            return;
         }
         boxKey = this.getBoxNameKeyById(id);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("active.2"),Globalization.getString("active.7")),okFun,null,0,true);
      }
      
      private function getBoxNameKeyById(param1:int) : String
      {
         switch(param1)
         {
            case 1001:
               return "active.3";
            case 1002:
               return "active.4";
            case 1003:
               return "active.5";
            case 1004:
               return "active.6";
            case 1005:
               return "active.7";
            default:
               return "";
         }
      }
      
      public function getView() : ActiveStatisticsWindow
      {
         return this.viewComponent as ActiveStatisticsWindow;
      }
      
      private function clearList() : void
      {
         while(this.getView().itemPanel.numChildren)
         {
            this.getView().itemPanel.removeChildAt(0);
         }
      }
      
      public function updateList(param1:Object) : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ActiveItem = null;
         var _loc7_:ActiveItem = null;
         this.clearList();
         var _loc2_:Array = [];
         for each(_loc3_ in XmlManager.ActiveStatistics.elements())
         {
            _loc6_ = new ActiveItem();
            _loc2_.push(_loc6_);
            _loc6_.addEventListener(ActiveItem.EVENT_GO,this.clickBtn);
            _loc6_.setData({
               "xml":_loc3_,
               "data":param1
            });
         }
         _loc2_.sortOn(["state","type"],Array.NUMERIC);
         _loc4_ = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc7_ = _loc2_[_loc5_];
            _loc7_.y = _loc5_ * this.itemH;
            this.getView().itemPanel.addChild(_loc7_);
            _loc5_++;
         }
      }
      
      public function show() : void
      {
         super.checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.CS_ACTIVE_GETACTIVEINFO);
         });
      }
      
      public function overMc(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1["state"]);
         switch(_loc2_)
         {
            case 1:
               param1.gotoAndPlay(3);
               break;
            case 2:
               param1.gotoAndStop(2);
               break;
            case 3:
               param1.gotoAndPlay(3);
         }
      }
      
      public function outMc(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1["state"]);
         switch(_loc2_)
         {
            case 1:
               param1.gotoAndStop(1);
               break;
            case 2:
               param1.gotoAndStop(2);
               break;
            case 3:
               param1.gotoAndPlay(3);
         }
      }
      
      private function isOpen(param1:int) : Boolean
      {
         var _loc2_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(param1));
         if(!_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.184")});
         }
         return _loc2_;
      }
      
      private function clickBtn(param1:Event) : void
      {
         var type:int = 0;
         var xml:XML = null;
         var mp:ModuleParams = null;
         var mp2:ModuleParams = null;
         var mt:ModuleParams = null;
         var event:Event = param1;
         type = ActiveItem(event.target).type as int;
         xml = XmlManager.ActiveStatistics.elements().(@type == type)[0];
         switch(type)
         {
            case ActiveType.type2:
               if(!this.isOpen(OpenSwitchEnum.step6))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open,0,true));
               break;
            case ActiveType.type3:
               if(!this.isOpen(OpenSwitchEnum.step36))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Kitchen));
               break;
            case ActiveType.type4:
               if(!this.isOpen(OpenSwitchEnum.step8))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_FriendModule,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type5:
               if(!this.isOpen(OpenSwitchEnum.step28))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_dayTaskWin));
               break;
            case ActiveType.type6:
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserPanel,ModuleParams.act_Open,SailBoatCabinTabLib.TAB_SAILING,true));
               break;
            case ActiveType.type7:
               if(!this.isOpen(OpenSwitchEnum.step23))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open,SailBoatCabinTabLib.TAB_VASSAL,true));
               break;
            case ActiveType.type8:
               if(!this.isOpen(OpenSwitchEnum.step2))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type9:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               mp = new ModuleParams(ModuleName.COPY_EliteChooseCopyWindow);
               sendNotification(NoticeConst.HANDLE_MODULE,mp);
               break;
            case ActiveType.type10:
               if(!this.isOpen(OpenSwitchEnum.step24))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_EXPLORE,"1004");
               break;
            case ActiveType.type11:
               if(!this.isOpen(OpenSwitchEnum.step19))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.GAMEARENA);
               break;
            case ActiveType.type14:
               if(!this.isOpen(OpenSwitchEnum.step22))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               if(!MainData.getInstance().userData.guild_id)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
                  return;
               }
               mp2 = new ModuleParams(ModuleName.module_Union);
               mp2.isCenter = true;
               mp2.data = 7;
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,mp2);
               break;
            case ActiveType.type15:
               if(!this.isOpen(OpenSwitchEnum.step23))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.ENTER_WORLDRES_SELF);
               break;
            case ActiveType.type12:
            case ActiveType.type17:
               if(!this.isOpen(OpenSwitchEnum.step27))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.TREASURE);
               break;
            case ActiveType.type16:
               if(!this.isOpen(OpenSwitchEnum.step13))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               mt = new ModuleParams(ModuleName.module_talks);
               mt.isCenter = true;
               sendNotification(NoticeConst.HANDLE_MODULE,mt);
               break;
            case ActiveType.type18:
               if(!this.isOpen(OpenSwitchEnum.step26))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.MAKEEQUIPMENT);
               break;
            case ActiveType.type19:
               if(!this.isOpen(OpenSwitchEnum.step9))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TrainModule,ModuleParams.act_Open,null,true));
               break;
            case ActiveType.type20:
               if(MainData.getInstance().groupData.roleModle.level < 35)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,2));
               break;
            case ActiveType.type22:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step40))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ASTROLABE,ModuleParams.act_Open,1));
               break;
            case ActiveType.type23:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step42))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_SOUL);
               break;
            case ActiveType.type24:
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("copyOnHook.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step44))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.TOWER_FIGHT_STAGE);
               break;
            case ActiveType.type25:
               if(MainData.getInstance().groupData.roleModle.level < 80)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"liveness"));
               break;
            case ActiveType.type26:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step49))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_GEM_INTEGRAL,ModuleParams.act_Open));
               break;
            case ActiveType.type27:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step48))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.MODULE_CRYSTAL);
               break;
            case ActiveType.type28:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step41))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.ALLBLUE);
               break;
            case ActiveType.type29:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step53))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.MYSTERY_SAILING_MODULE);
               break;
            case ActiveType.type30:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step54))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
               {
                  facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.fubenguajitishi,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(TeamTools.isMopup())
               {
                  return;
               }
               GameScene.enterScene(GameScene.MANLY_MODULE);
               break;
            case ActiveType.type31:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"serverChallenge"));
               break;
            case ActiveType.type32:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ACTIVITY,ModuleParams.act_Open,"boat"));
               break;
            case ActiveType.type33:
               if(MainData.getInstance().userData.guild_id == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Union,ModuleParams.act_Open,{"indexID":5},true));
               break;
            case ActiveType.type34:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step61))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.ELEMENT_LEVELUP_MODULE,ModuleParams.act_Open,1));
               break;
            case ActiveType.type35:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step59))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.ALLBLUE,"ShowAllblueLevelUp");
               break;
            case ActiveType.type36:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.SPIRIT_FOREST,{"show":"ShowSpiritTraining"});
               break;
            case ActiveType.type37:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step62))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":xml.@tips,
                     "textFormat":TextFormatLib.red_14px
                  });
                  return;
               }
               GameScene.enterScene(GameScene.PEAKEDNESS,"showHireWin");
         }
      }
   }
}

