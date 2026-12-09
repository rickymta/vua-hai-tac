package game.modules.mainUI.mediator
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.guide.view.GuideArrow;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.modules.mainUI.view.CountList;
   import game.modules.task.guide.GuideTools;
   import game.modules.task.model.TeamTools;
   import game.modules.town.MapId;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.AutoLoadMovieClip;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TopCapabilityMediator extends PirateMediator
   {
      
      public static const NAME:String = "CapabilityMediator";
      
      private var btns:Array;
      
      private var checks:Array;
      
      public function TopCapabilityMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         this.btns = [];
         this.checks = [OpenSwitchEnum.step5,OpenSwitchEnum.step7,OpenSwitchEnum.step23,OpenSwitchEnum.step6];
         super(NAME,viewComponent);
         DisplayObject(viewComponent.setUpBtn).addEventListener(MouseEvent.CLICK,this.clickSetUpHandler);
         DisplayObject(viewComponent.resourceBtn).addEventListener(MouseEvent.CLICK,this.clickResourceHandler);
         DisplayObject(viewComponent.portBtn).addEventListener(MouseEvent.CLICK,this.clickPortHandler);
         DisplayObject(viewComponent.worldBtn).addEventListener(MouseEvent.CLICK,this.clickWorldHandler);
         DisplayObject(viewComponent.shipBtn).addEventListener(MouseEvent.CLICK,this.clickShipHandler);
         DisplayObject(viewComponent.hideBtn).addEventListener(MouseEvent.CLICK,this.hidePlayerHandler);
         DisplayObject(viewComponent.showBtn).addEventListener(MouseEvent.CLICK,this.showPlayerHandler);
         DisplayObject(viewComponent.mailBtn).addEventListener(MouseEvent.CLICK,this.showMail);
         DisplayObject(viewComponent.setUpBtn).addEventListener(MouseEvent.CLICK,this.clickHelp);
         this.btns = [viewComponent.worldBtn,viewComponent.portBtn,viewComponent.resourceBtn,viewComponent.shipBtn];
         this.reset();
         viewComponent.showHandler = function():void
         {
            if(MapId.showHeroCount < 0)
            {
               sendNotification(NoticeConst.CS_USER_GETSETTINGS);
            }
            updateShowHero();
            checkMapName();
            updatePos();
         };
      }
      
      override public function onRemove() : void
      {
         DisplayObject(viewComponent.setUpBtn).removeEventListener(MouseEvent.CLICK,this.clickSetUpHandler);
         DisplayObject(viewComponent.resourceBtn).removeEventListener(MouseEvent.CLICK,this.clickResourceHandler);
         DisplayObject(viewComponent.portBtn).removeEventListener(MouseEvent.CLICK,this.clickPortHandler);
         DisplayObject(viewComponent.worldBtn).removeEventListener(MouseEvent.CLICK,this.clickWorldHandler);
         DisplayObject(viewComponent.shipBtn).removeEventListener(MouseEvent.CLICK,this.clickShipHandler);
         DisplayObject(viewComponent.hideBtn).removeEventListener(MouseEvent.CLICK,this.hidePlayerHandler);
         DisplayObject(viewComponent.showBtn).removeEventListener(MouseEvent.CLICK,this.showPlayerHandler);
         DisplayObject(viewComponent.mailBtn).removeEventListener(MouseEvent.CLICK,this.showMail);
         DisplayObject(viewComponent.setUpBtn).removeEventListener(MouseEvent.CLICK,this.clickHelp);
      }
      
      private function clickHelp(param1:Event) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MODULE_VALUABLE_BOOK))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_VALUABLE_BOOK,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_VALUABLE_BOOK,ModuleParams.act_Open));
         }
      }
      
      private function clickShipHandler(param1:Event) : void
      {
         this.hideGuide();
         GameScene.enterScene(GameScene.SAILBOAT);
      }
      
      private function showMail(param1:MouseEvent) : void
      {
         this.stopNewMail();
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Mail))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Mail));
         }
      }
      
      private function showPlayerHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         this.showList();
      }
      
      public function updateShowHero() : void
      {
         this.updateShow();
      }
      
      private function updateShow() : void
      {
         if(MapId.showHeroCount > 0)
         {
            DisplayObject(viewComponent.showBtn).visible = false;
            DisplayObject(viewComponent.hideBtn).visible = true;
         }
         else
         {
            DisplayObject(viewComponent.hideBtn).visible = false;
            DisplayObject(viewComponent.showBtn).visible = true;
         }
      }
      
      private function updatePos() : void
      {
         viewComponent.updatePos();
      }
      
      private function hidePlayerHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         this.showList();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step5):
               this.reset();
               break;
            case NoticeConst.STAGE_RESIZE:
               this.updatePos();
               break;
            case NoticeConst.OPENSTEP_PLAY:
               this.openStep(param1.getBody());
               break;
            case NoticeConst.SC_TOWN_HIDE:
               this.updateShow();
               break;
            case NoticeConst.TOWN_CHANGE:
               this.checkMapName();
               break;
            case NoticeConst.SET_NEWMAIL:
               this.playNewMail();
               break;
            case NoticeConst.GUIDE_SHOWARROW:
               _loc2_ = {};
               _loc2_.stepid = param1.getBody();
               _loc2_.isArrow = true;
               _loc2_.noShowEffect = true;
               this.openStep(_loc2_);
               break;
            case NoticeConst.CS_UNREAD_MAILNUM:
               _loc3_ = int(param1.getBody().num);
               this.upDataMail(_loc3_);
         }
      }
      
      public function upDataMail(param1:int) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(param1 > 999)
         {
            param1 = 999;
         }
         sendNotification(NoticeConst.CS_ADD_UNREAD_MAIL,{
            "type":NoticeInfoLib.UNREAD_MAIL,
            "num":param1
         });
      }
      
      private function getUnreadMailNum() : void
      {
         var _loc1_:TownMapProxy = AppFacade.instance.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         _loc1_.notReadMailNum();
      }
      
      private function checkMapName() : void
      {
         if(MapId.curMapId)
         {
            this.viewComponent.txtTitle.text = MapId.getTownMapNameForId(MapId.curMapId);
         }
      }
      
      private function showList() : void
      {
         DisplayObjectContainer(this.viewComponent).parent.addChild(DisplayObjectContainer(this.viewComponent));
         DisplayObjectContainer(this.viewComponent).addChild(CountList.ins);
         CountList.ins.x = DisplayObject(viewComponent.showBtn).x;
         CountList.ins.y = DisplayObject(viewComponent.showBtn).y + 20;
         CountList.ins.show();
      }
      
      public function openStep(param1:Object) : void
      {
         var inx:int;
         var stepid:int = 0;
         var isArrow:Boolean = false;
         var btn:DisplayObject = null;
         var onComplete:Function = null;
         var data:Object = param1;
         onComplete = function():void
         {
            btn.visible = true;
            if(isArrow)
            {
               sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,viewComponent,GuideTools.ins.getTopTips(stepid),[btn.x - btn.width / 2 - 8,btn.y]]);
            }
         };
         stepid = int(data.stepid);
         isArrow = Boolean(data.isArrow);
         if(!(stepid == OpenSwitchEnum.step7 || stepid == OpenSwitchEnum.step23 || stepid == OpenSwitchEnum.step6))
         {
            return;
         }
         this.reset();
         this.hideGuide();
         DisplayObject(this.viewComponent).parent && DisplayObject(this.viewComponent).parent.addChild(DisplayObject(this.viewComponent));
         inx = this.checks.indexOf(stepid);
         btn = this.btns[inx];
         btn.visible = false;
         if(stepid == OpenSwitchEnum.step6)
         {
            if(data.noShowEffect)
            {
               onComplete();
            }
            else
            {
               this.playShowShip(onComplete);
            }
         }
         else
         {
            this.playShow(onComplete,btn);
         }
      }
      
      private function playNewMail() : void
      {
         this.viewComponent.mcNewMail.visible = true;
         this.viewComponent.mcNewMail.play();
      }
      
      private function stopNewMail() : void
      {
         this.viewComponent.mcNewMail.visible = false;
         this.viewComponent.mcNewMail.stop();
      }
      
      private function hideGuide() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
      }
      
      public function playShowShip(param1:Function) : void
      {
         var mc:MovieClip = null;
         var fn:Function = param1;
         mc = this.viewComponent.mcShowShip;
         mc.visible = true;
         mc.gotoAndPlay(1);
         Core.frameAdv.delayedCall(mc.totalFrames,function():void
         {
            mc.stop();
            mc.visible = false;
            fn();
         });
      }
      
      public function playShow(param1:Function, param2:DisplayObject) : void
      {
         var mc:AutoLoadMovieClip = null;
         var playEnd:Function = null;
         var fn:Function = param1;
         var btn:DisplayObject = param2;
         playEnd = function():void
         {
            mc.dispose();
            mc.parent && mc.parent.removeChild(mc);
            fn();
         };
         mc = new AutoLoadMovieClip();
         DisplayObjectContainer(viewComponent).addChild(mc);
         mc.addEventListener(AutoLoadMovieClip.event_playComplete,playEnd);
         mc.addEventListener(IOErrorEvent.IO_ERROR,playEnd);
         mc.setData("ButtonPlaySHOW_MC","swfs/mc/ButtonPlaySHOW_MC.swf");
         mc.x = btn.x;
         mc.y = btn.y;
         mc.play();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.OPENSTEP_PLAY,NoticeConst.STAGE_RESIZE,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step5),NoticeConst.SC_TOWN_HIDE,NoticeConst.TOWN_CHANGE,NoticeConst.SET_NEWMAIL,NoticeConst.GUIDE_SHOWARROW,NoticeConst.CS_UNREAD_MAILNUM];
      }
      
      private function reset() : void
      {
         var _loc2_:int = 0;
         var _loc3_:DisplayObject = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.btns.length)
         {
            _loc2_ = int(this.checks[_loc1_]);
            _loc3_ = this.btns[_loc1_] as DisplayObject;
            if(_loc2_)
            {
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(_loc2_))
               {
                  _loc3_.visible = true;
               }
               else
               {
                  _loc3_.visible = false;
               }
            }
            else
            {
               _loc3_.visible = true;
            }
            _loc1_++;
         }
      }
      
      private function dayTaskHandler(param1:MouseEvent) : void
      {
         this.hideGuide();
         if(PopUpCenter.containsWin(ModuleName.module_dayTaskWin))
         {
            this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_dayTaskWin,ModuleParams.act_Close));
         }
         else
         {
            this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_dayTaskWin,0,null,true));
         }
      }
      
      private function clickWorldHandler(param1:MouseEvent) : void
      {
         if(!TeamTools.isMopup())
         {
            sendNotification(NoticeConst.AUTOWAY_CLEAR);
            sendNotification(NoticeConst.ENTER_WORLDMAP);
         }
      }
      
      private function clickPortHandler(param1:MouseEvent) : void
      {
         if(!TeamTools.isMopup())
         {
            this.hideGuide();
            sendNotification(NoticeConst.AUTOWAY_CLEAR);
            sendNotification(NoticeConst.ENTER_PORT_SELF);
         }
      }
      
      private function clickResourceHandler(param1:MouseEvent) : void
      {
         if(!TeamTools.isMopup())
         {
            this.hideGuide();
            sendNotification(NoticeConst.AUTOWAY_CLEAR);
            sendNotification(NoticeConst.ENTER_WORLDRES_SELF);
         }
      }
      
      private function clickSetUpHandler(param1:MouseEvent) : void
      {
      }
   }
}

