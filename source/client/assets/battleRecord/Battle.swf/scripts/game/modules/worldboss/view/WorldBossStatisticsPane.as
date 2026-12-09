package game.modules.worldboss.view
{
   import game.manager.UIManager;
   import game.modules.mainUI.view.CountList;
   import game.modules.worldboss.mediator.WorldBossStatisticsPaneMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.pane.TitlePane;
   import mmo.utils.CountTimer;
   import util.Globalization;
   
   public class WorldBossStatisticsPane extends ModulePart implements IModulePart
   {
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var lbltime:Label;
      
      public var lblcount:Label;
      
      public var lbl3:Label;
      
      public var timer:CountTimer;
      
      public var btnLeave:Button;
      
      public var title:TitlePane;
      
      public var btnShow:Button;
      
      public var btnHide:Button;
      
      public function WorldBossStatisticsPane()
      {
         super();
         this.init();
         this.isLive = true;
         AppFacade.instance.registerMediator(new WorldBossStatisticsPaneMediator(null,this));
      }
      
      public function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("win_blank");
         addChild(_loc1_);
         _loc1_.setSize(192,142);
         this.timer = new CountTimer();
         this.title = new TitlePane(Globalization.getString("Gl.162"));
         this.title.setSize(180,142);
         addChild(this.title);
         this.title.y = -12;
         this.title.x = 5;
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         addChild(_loc2_);
         _loc2_.setSize(160,24);
         _loc2_.x = 10;
         _loc2_.y = 30;
         var _loc3_:UISkin = UIManager.getUISkin("text_bg");
         addChild(_loc3_);
         _loc3_.setSize(160,24);
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y + 30;
         this.lbl2 = new Label(Globalization.getString("Gl.163"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl2);
         this.lbl2.x = _loc2_.x + 5;
         this.lbl2.y = _loc2_.y + 3;
         this.lbl3 = new Label(Globalization.getString("Gl.164"),TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl3);
         this.lbl3.x = _loc3_.x + 5;
         this.lbl3.y = _loc3_.y + 3;
         this.lbltime = new Label("00:00:00",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lbltime);
         this.lbltime.x = this.lbl2.x + 95;
         this.lbltime.y = this.lbl2.y;
         this.lblcount = new Label("9999",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblcount);
         this.lblcount.x = this.lbl3.x + 95;
         this.lblcount.y = this.lbl3.y;
         this.btnLeave = new Button(Globalization.getString("Gl.165"),TextFormatLib.format_0xFFB932_12px,70);
         addChild(this.btnLeave);
         this.btnLeave.x = 97;
         this.btnLeave.y = 92;
         this.btnShow = new Button(Globalization.getString("Gl.166"),TextFormatLib.format_0xFFB932_12px,70);
         addChild(this.btnShow);
         this.btnShow.x = 21;
         this.btnShow.y = 92;
         this.btnHide = new Button(Globalization.getString("Gl.167"),TextFormatLib.format_0xFFB932_12px,70);
         addChild(this.btnHide);
         this.btnHide.x = this.btnShow.x;
         this.btnHide.y = this.btnShow.y;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         CountList.ins.hide();
         super.close();
      }
   }
}

