package game.modules.seaSoul.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.mediator.SeaSoulMediator;
   import game.modules.seaSoul.view.component.PalaceNavigate;
   import game.modules.seaSoul.view.ui.PalacePanel;
   import game.modules.seaSoul.view.ui.RefinePanel;
   import game.modules.seaSoul.view.ui.SeaSoulTipsInfo;
   import game.modules.seaSoul.view.ui.StarfishPanel;
   import game.modules.seaSoul.view.ui.TopButtonUI;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class SeaSoulScene extends ModulePart
   {
      
      private var _bg:MovieClip;
      
      private var _title:UISkin;
      
      private var _topUI:TopButtonUI;
      
      private var _propertyLayer:Sprite;
      
      public var refinePanel:RefinePanel;
      
      public var starfishPanel:StarfishPanel;
      
      public var palacePanel:PalacePanel;
      
      public var palaceNavigate:PalaceNavigate;
      
      public function SeaSoulScene()
      {
         super();
         this.initUI();
         this.isLive = false;
         AppFacade.instance.registerMediator(new SeaSoulMediator(this));
      }
      
      private function initUI() : void
      {
         this._bg = AssetManager.getMc("SeaSoulBgMc");
         this.addChild(this._bg);
         this._title = UIManager.getUISkin("seaSoulTitle");
         this._title.x = 18;
         this._title.y = 8;
         this.addChild(this._title);
         this._topUI = new TopButtonUI();
         this._topUI.x = Core.stgW - this._topUI.width;
         this.addChild(this._topUI);
         this._propertyLayer = new Sprite();
         this._propertyLayer.x = 248;
         this._propertyLayer.y = 8;
         this.addChild(this._propertyLayer);
         this._propertyLayer.buttonMode = true;
         var _loc1_:UISkin = UIManager.getUISkin("seaSoulTotal");
         this._propertyLayer.addChild(_loc1_);
         this._propertyLayer.addEventListener(MouseEvent.ROLL_OVER,this.onPropertyRollOver);
         this._propertyLayer.addEventListener(MouseEvent.ROLL_OUT,this.onPropertyRollOut);
         this.refinePanel = new RefinePanel();
         this.refinePanel.y = 92;
         this.addChild(this.refinePanel);
         var _loc2_:Label = new Label(Globalization.getString("seaSoul.39"),TextFormatLib.format_0xFFFFFF_14px);
         _loc2_.x = 8;
         _loc2_.y = 272;
         _loc2_.width = 200;
         _loc2_.wordWrap = true;
         this.addChild(_loc2_);
         this.starfishPanel = new StarfishPanel();
         this.starfishPanel.x = Core.stgW - 666 >> 1;
         this.starfishPanel.y = 140;
         this.addChild(this.starfishPanel);
         this.starfishPanel.addEventListener(SeaSoulManager.START_PLAY,this.onPlayHandler);
         this.starfishPanel.addEventListener(SeaSoulManager.END_PLAY,this.onPlayHandler);
         this.palacePanel = new PalacePanel();
         this.palacePanel.x = Core.stgW - 268;
         this.palacePanel.y = 90;
         this.addChild(this.palacePanel);
         this.palacePanel.selectSonPalace = this.selectPalaceHandler;
         this.palacePanel.addEventListener(SeaSoulManager.START_PLAY,this.onPalacePlayHandler);
         this.palacePanel.addEventListener(SeaSoulManager.END_PLAY,this.onPalacePlayHandler);
         this.palaceNavigate = new PalaceNavigate();
         this.palaceNavigate.x = Core.stgW - 235;
         this.palaceNavigate.y = Core.stgH - 70;
         this.addChild(this.palaceNavigate);
         this.palaceNavigate.palaceChangeFun = this.changePalaceHandler;
      }
      
      private function onPalacePlayHandler(param1:Event) : void
      {
         this.palaceNavigate.isCanClick = param1.type == SeaSoulManager.END_PLAY ? true : false;
      }
      
      private function onPlayHandler(param1:Event) : void
      {
         this.palacePanel.isCanClick = param1.type == SeaSoulManager.END_PLAY ? true : false;
      }
      
      private function onPropertyRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this._propertyLayer.localToGlobal(new Point(0,30));
         SeaSoulManager.addPropertyTips.showAllProperty(_loc2_);
      }
      
      private function onPropertyRollOut(param1:MouseEvent) : void
      {
         var _loc2_:SeaSoulTipsInfo = SeaSoulManager.addPropertyTips;
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
      }
      
      private function changePalaceHandler(param1:int) : void
      {
         this.palacePanel.updatePalacePanel(param1,true);
      }
      
      private function selectPalaceHandler(param1:int) : void
      {
         this.starfishPanel.updateStarfish(this.palaceNavigate.selectPalaceId,param1);
      }
      
      public function resizeStage() : void
      {
         this._bg.x = Core.stgW - this._bg.width >> 1;
         this._bg.y = Core.stgH - this._bg.height >> 1;
         this._topUI.x = Core.stgW - this._topUI.width;
         this.starfishPanel.x = Core.stgW - 666 >> 1;
         this.palacePanel.x = Core.stgW - 268;
         this.palaceNavigate.x = Core.stgW - 220;
         this.palaceNavigate.y = Core.stgH - 60;
      }
      
      override public function dispose() : void
      {
         this.starfishPanel.playTimer.stop();
         this.starfishPanel.playTimer = null;
         AppFacade.instance.removeMediator(SeaSoulMediator.NAME);
         super.dispose();
      }
   }
}

