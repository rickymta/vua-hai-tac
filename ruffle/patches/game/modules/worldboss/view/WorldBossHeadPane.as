package game.modules.worldboss.view
{
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import game.modules.worldboss.mediator.WorldBossHeadPaneMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.MaskProgressBar;
   import mmo.utils.AutoLoadBmp;
   
   public class WorldBossHeadPane extends ModulePart implements IModulePart
   {
      
      public var lbllevel:Label;
      
      public var lblname:Label;
      
      public var bossPro:MaskProgressBar;
      
      public var borderBg:UISkin;
      
      public var headerBmp:AutoLoadBmp;
      
      public var chkAuto:CheckBox;
      
      public function WorldBossHeadPane()
      {
         super();
         this.init();
         this.isLive = true;
         AppFacade.instance.registerMediator(new WorldBossHeadPaneMediator(null,this));
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         addChild(_loc1_);
         _loc1_.setSize(320,60);
         this.borderBg = UIManager.getUISkin("formation_bg");
         addChild(this.borderBg);
         this.borderBg.setSize(50,50);
         this.lbllevel = new Label("Lv.9999",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbllevel);
         this.lblname = new Label("Tên boss",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblname);
         this.bossPro = new MaskProgressBar();
         addChild(this.bossPro);
         this.bossPro.labelTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this.chkAuto = new CheckBox("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.chkAuto);
         var _loc2_:Bitmap = new AutoLoadBmp("bitmaps/boss/autoAttack.png");
         this.chkAuto.addChild(_loc2_);
         _loc2_.x = 20;
         this.borderBg.x = 4;
         this.borderBg.y = 5;
         this.lbllevel.x = 90;
         this.lbllevel.y = 7;
         this.bossPro.x = 56;
         this.bossPro.y = 30;
         this.lblname.x = 137;
         this.lblname.y = 7;
         this.chkAuto.x = 203;
         this.chkAuto.y = 10;
         this.headerBmp = new AutoLoadBmp();
         addChild(this.headerBmp);
         this.headerBmp.x = this.borderBg.x;
         this.headerBmp.y = this.borderBg.y;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
   }
}

