package game.modules.task.view
{
   import com.greensock.TweenMax;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.UIManager;
   import game.modules.guide.view.GuideArrow;
   import game.modules.task.guide.GuideTools;
   import game.modules.task.view.com.TrackingPane;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.RadioTxtButton;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class TrackingWin extends UISprite implements IModulePart
   {
      
      private var paneAlready:TrackingPane;
      
      private var paneCanAccept:TrackingPane;
      
      private var gpCanAccept:RadioTxtButton;
      
      private var gpAlready:RadioTxtButton;
      
      private var btnCanAccept:ImgButton;
      
      private var btnAlready:ImgButton;
      
      private var btnshow:ImgButton;
      
      private var btnHide:ImgButton;
      
      private var s:Sprite;
      
      private var sprite:UISprite;
      
      private var lastTarget:Object;
      
      private var bgImg:Bitmap;
      
      private var tab:TabPane;
      
      private var bg:UISkin;
      
      private var btn_hide:Button;
      
      private var btn_open:Button;
      
      private var w:int = 180;
      
      public function TrackingWin()
      {
         super();
         this.paneAlready = new TrackingPane();
         this.paneCanAccept = new TrackingPane();
         this.paneCanAccept.isCanAccept = true;
         this.s = new Sprite();
         addChild(this.s);
         this.bg = UIManager.getUISkin("tab_up_smallbg");
         this.s.addChild(this.bg);
         this.bg.width = 147;
         this.bg.y = 10;
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,this.w,206,10,10);
         _loc1_.graphics.endFill();
         this.bgImg = new Bitmap(new BitmapData(this.w,206,true,0));
         this.bgImg.bitmapData.draw(_loc1_);
         this.s.addChild(this.bgImg);
         this.sprite = new UISprite();
         this.s.addChild(this.sprite);
         this.s.mouseEnabled = false;
         this.sprite.addChild(this.paneAlready);
         this.sprite.addChild(this.paneCanAccept);
         this.paneCanAccept.y = this.paneAlready.y = 30;
         this.btn_hide = new Button("",null,26,UIManager.getMultiUISkin("btn_packUp"));
         this.btn_hide.y = -20;
         this.btn_hide.x = 160;
         this.btn_hide.buttonMode = true;
         this.btn_hide.visible = false;
         addChild(this.btn_hide);
         this.btn_open = new Button("",null,26,UIManager.getMultiUISkin("btn_openUp"));
         this.btn_open.y = -20;
         this.btn_open.x = 160;
         this.btn_open.buttonMode = true;
         addChild(this.btn_open);
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         this.tab = new TabPane([Globalization.getString("Globalization.363"),Globalization.getString("Globalization.364")],0,64,100,100,UIManager.getMultiUISkin("tab_up_small"));
         this.tab.checkTextFormat = TextFormatLib.format_0xFFCD75_12px;
         this.tab.normalTextFormat = TextFormatLib.format_0xfff5ce_12px;
         this.s.addChild(this.tab);
         this.tab.x = 9;
         this.tab.y = 28;
         var _loc2_:ImgButton = this.s.addChild(new ImgButton(UIManager.getMultiUISkin("taskShortcut"))) as ImgButton;
         _loc2_.x = 136;
         _loc2_.y = 5;
         _loc2_.addEventListener(MouseEvent.CLICK,this.clickOpenTask);
         this.btnshow = new ImgButton(UIManager.getMultiUISkin("btn_add"));
         this.s.addChild(this.btnshow);
         this.btnshow.x = 163;
         this.btnshow.y = 11;
         this.btnshow.addEventListener(MouseEvent.CLICK,this.btnshowClick);
         this.btnHide = new ImgButton(UIManager.getMultiUISkin("btn_reduce"));
         this.s.addChild(this.btnHide);
         this.btnHide.x = this.btnshow.x;
         this.btnHide.y = this.btnshow.y;
         this.btnHide.addEventListener(MouseEvent.CLICK,this.btnHideClick);
         this.addEventListener(MouseEvent.ROLL_OUT,this.rollOut);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.rollOver);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.change);
         this.tab.selectedIndex = 0;
         this.rollOut(null);
         AppFacade.instance.registerMediator(new TrackingWinMediator(null,this));
         this.isLive = true;
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         TweenMax.allTo([this.s,this.s],0.2,{
            "x":0,
            "onComplete":this.tweenHidePanel
         });
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         this.btn_open.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.s,this.s],0.2,{
            "x":200,
            "onComplete":this.tweenShowPanel
         });
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.btn_open.visible = true;
         this.btn_open.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_open.visible = false;
         this.btn_hide.visible = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
      }
      
      override public function dispose() : void
      {
         this.hideGuide();
         AppFacade.instance.removeMediator(TrackingWinMediator.NAME);
         super.dispose();
      }
      
      private function rollOut(param1:Event) : void
      {
         this.bgImg.visible = false;
         this.paneAlready.sPane.alwaysHideScrollBar = true;
         this.paneCanAccept.sPane.alwaysHideScrollBar = true;
      }
      
      private function rollOver(param1:Event) : void
      {
         if(this.paneAlready.visible)
         {
            this.paneAlready.sPane.alwaysHideScrollBar = false;
         }
         else
         {
            this.paneCanAccept.sPane.alwaysHideScrollBar = false;
         }
         this.bgImg.visible = true;
      }
      
      private function mouseEvent(param1:Event) : void
      {
         if(this.lastTarget == param1.currentTarget)
         {
            this.lastTarget = null;
            return;
         }
      }
      
      private function clickOpenTask(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_TaskWin,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_TaskWin))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function btnshowClick(param1:Event) : void
      {
         this.btnHide.visible = true;
         this.sprite.visible = true;
      }
      
      private function btnHideClick(param1:Event) : void
      {
         this.btnHide.visible = false;
         this.sprite.visible = false;
      }
      
      private function change(param1:Event) : void
      {
         if(this.tab.selectedIndex == 1)
         {
            this.paneCanAccept.visible = true;
            this.paneAlready.visible = false;
         }
         else
         {
            this.paneAlready.visible = true;
            this.paneCanAccept.visible = false;
         }
      }
      
      public function initTask() : void
      {
         this.paneAlready.initTask();
         this.paneCanAccept.initTask();
         this.switchShowPanel();
      }
      
      public function addTask(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:TaskInfo = MainData.getInstance().taskData.list[param1];
         if(_loc3_.taskState == TaskState.t_canAccept || _loc3_.taskState == TaskState.t_NoAccept)
         {
            this.paneCanAccept.addTask(param1,param2);
         }
         else
         {
            this.paneAlready.addTask(param1,param2);
         }
         this.switchShowPanel();
      }
      
      public function switchShowPanel() : void
      {
         if(this.paneAlready.curNum)
         {
            this.tab.selectedIndex = 0;
         }
         else if(this.paneCanAccept.curNum)
         {
            this.tab.selectedIndex = 1;
         }
      }
      
      public function delTask(param1:int, param2:Boolean = true) : void
      {
         this.paneCanAccept.delTask(param1,param2);
         this.paneAlready.delTask(param1,param2);
         this.switchShowPanel();
      }
      
      public function updateTask(param1:int, param2:Boolean = true) : void
      {
         this.paneAlready.updateTask(param1,param2);
         this.paneCanAccept.updateTask(param1,param2);
      }
      
      public function refreshNow() : void
      {
         this.paneAlready.refreshUI();
         this.paneCanAccept.refreshUI();
         this.switchShowPanel();
      }
      
      public function show(param1:Object) : void
      {
         this.x = Core.stgW - 182;
         this.y = 170;
      }
      
      public function close() : void
      {
      }
      
      public function hideGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      public function checkGuide() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,this,GuideTools.tips1,[0,62]]);
      }
   }
}

