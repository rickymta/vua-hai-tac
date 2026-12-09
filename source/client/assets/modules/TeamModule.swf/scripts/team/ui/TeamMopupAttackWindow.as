package team.ui
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.WindowEvent;
   import org.puremvc.as3.patterns.facade.Facade;
   import team.mediator.TeamMopupAttackMediator;
   import util.Globalization;
   
   public class TeamMopupAttackWindow extends PopUpWindow
   {
      
      public var beginBtn:DisplayObject;
      
      public var stopBtn:DisplayObject;
      
      public var exp:Label;
      
      public var expericne:Label;
      
      public var list:TileList;
      
      public var attackCount:Label;
      
      public var attackWinCount:Label;
      
      public var attackLoseCount:Label;
      
      public var attackTime:Label;
      
      public var armyIcon:Icon;
      
      public var armyLevel:Label;
      
      public var armyName:Label;
      
      public var residueCon:Sprite;
      
      public var totalCon:Sprite;
      
      public var fighting:Label;
      
      public var endFight:Label;
      
      private var sc:ScrollPane;
      
      private var ctcArmyName:CtrlTitleContainer;
      
      private var ctcArmyLevel:CtrlTitleContainer;
      
      private var expLabel:Label;
      
      private var expericneLabel:Label;
      
      private var attackTimeLable:Label;
      
      private var attackCountLabel:Object;
      
      private var attackWinCountLabel:Label;
      
      private var attackLoseCountLabel:Label;
      
      private var intro:Label;
      
      public var onWinClose:Function;
      
      public function TeamMopupAttackWindow()
      {
         super(620,390);
         this.isLive = false;
         this.initUI();
         this.title = Globalization.getString("teamModule.58");
         Facade.getInstance().registerMediator(new TeamMopupAttackMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc8_:UISkin = null;
         var _loc1_:DisplayObject = addChild(new CtrlPaneBg(170,120,Globalization.getString("teamModule.59")));
         _loc1_.x = 10;
         _loc1_.y = 30;
         var _loc2_:UISkin = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc2_.width = 155;
         _loc2_.height = 22;
         _loc2_.x = 10;
         _loc2_.y = 73;
         var _loc3_:UISkin = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc3_.width = 155;
         _loc3_.height = 22;
         _loc3_.x = 10;
         _loc3_.y = 100;
         this.expericneLabel = addChild(new Label(Globalization.getString("teamModule.60"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.expericneLabel.x = 20;
         this.expericneLabel.y = 74;
         this.expLabel = addChild(new Label(Globalization.getString("teamModule.61"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.expLabel.x = 20;
         this.expLabel.y = 100;
         this.exp = addChild(new Label("",null)) as Label;
         this.exp.x = 95;
         this.exp.y = 74;
         this.expericne = addChild(new Label("",null)) as Label;
         this.expericne.x = 95;
         this.expericne.y = 100;
         var _loc4_:DisplayObject = addChild(new CtrlPaneBg(170,220,Globalization.getString("teamModule.62")));
         _loc4_.x = 10;
         _loc4_.y = 155;
         this.list = addChild(new TileList(55,55,new ClassFactory(TeamMopupAttackItem),3,1,1)) as TileList;
         this.sc = addChild(new ScrollPane(55 * 3,55 * 3)) as ScrollPane;
         this.sc.addToPane(this.list);
         this.sc.x = 15;
         this.sc.y = 180;
         this.list.canFouces = false;
         this.list.canSelected = false;
         var _loc5_:UISkin = UIManager.getUISkin("group_bg");
         _loc5_.width = 414;
         _loc5_.height = 210;
         _loc5_.x = 190;
         _loc5_.y = 30;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("icon_bg");
         _loc6_.width = 200;
         _loc6_.height = 110;
         _loc6_.x = 208;
         _loc6_.y = 36;
         this.addChild(_loc6_);
         this.armyIcon = addChild(new Icon()) as Icon;
         this.armyIcon.x = 210;
         this.armyIcon.y = 38;
         this.residueCon = addChild(new Sprite()) as Sprite;
         this.residueCon.x = 335;
         var _loc7_:UISkin = addChild(UIManager.getUISkin("xg")) as UISkin;
         _loc7_.x = this.residueCon.x + 20;
         this.totalCon = addChild(new Sprite()) as Sprite;
         this.totalCon.x = this.residueCon.x + 40;
         this.residueCon.y = _loc7_.y = this.totalCon.y = 110;
         this.ctcArmyLevel = new CtrlTitleContainer(Globalization.getString("teamModule.21"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         this.ctcArmyName = new CtrlTitleContainer(Globalization.getString("teamModule.20"),TextFormatLib.format_0xFFED89_12px_center);
         this.ctcArmyLevel.y = 156;
         this.ctcArmyName.y = 190;
         this.ctcArmyName.x = this.ctcArmyLevel.x = 200;
         addChild(this.ctcArmyLevel);
         addChild(this.ctcArmyName);
         this.armyLevel = addChild(new Label()) as Label;
         this.armyLevel.x = 328;
         this.armyLevel.y = 156;
         this.armyName = addChild(new Label()) as Label;
         this.armyName.x = 285;
         this.armyName.y = 190;
         _loc8_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc8_.width = 155;
         _loc8_.height = 22;
         _loc8_.x = 415;
         _loc8_.y = 38;
         _loc8_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc8_.width = 155;
         _loc8_.height = 22;
         _loc8_.x = 415;
         _loc8_.y = 62;
         _loc8_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc8_.width = 155;
         _loc8_.height = 22;
         _loc8_.x = 415;
         _loc8_.y = 106;
         _loc8_ = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc8_.width = 155;
         _loc8_.height = 22;
         _loc8_.x = 415;
         _loc8_.y = 128;
         this.fighting = addChild(new Label(Globalization.getString("teamModule.63"),TextFormatLib.format_0x00a8ff_14px)) as Label;
         this.fighting.x = 450;
         this.fighting.y = 38;
         this.fighting.visible = false;
         this.endFight = addChild(new Label(Globalization.getString("teamModule.64"),TextFormatLib.format_0x00a8ff_14px)) as Label;
         this.endFight.x = 450;
         this.endFight.y = 38;
         this.endFight.visible = false;
         this.attackTimeLable = addChild(new Label(Globalization.getString("teamModule.65"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.attackTimeLable.x = 415;
         this.attackTimeLable.y = 62;
         this.attackCountLabel = addChild(new Label(Globalization.getString("teamModule.66"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.attackCountLabel.x = 415;
         this.attackCountLabel.y = 84;
         this.attackWinCountLabel = addChild(new Label(Globalization.getString("teamModule.67"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.attackWinCountLabel.x = 415;
         this.attackWinCountLabel.y = 106;
         this.attackLoseCountLabel = addChild(new Label(Globalization.getString("teamModule.68"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.attackLoseCountLabel.x = 415;
         this.attackLoseCountLabel.y = 128;
         this.attackTime = addChild(new Label("",null)) as Label;
         this.attackTime.x = 516;
         this.attackTime.y = 62;
         this.attackCount = addChild(new Label("",null)) as Label;
         this.attackCount.x = 516;
         this.attackCount.y = 84;
         this.attackWinCount = addChild(new Label("",null)) as Label;
         this.attackWinCount.x = 516;
         this.attackWinCount.y = 106;
         this.attackLoseCount = addChild(new Label("",null)) as Label;
         this.attackLoseCount.x = 516;
         this.attackLoseCount.y = 128;
         this.beginBtn = addChild(new Button(Globalization.getString("Globalization.37"),null,80));
         this.stopBtn = addChild(new Button(Globalization.getString("Globalization.38"),null,80));
         this.beginBtn.x = this.stopBtn.x = 460;
         this.beginBtn.y = this.stopBtn.y = 200;
         this.beginBtn.visible = this.stopBtn.visible = false;
         var _loc9_:UISkin = UIManager.getUISkin("group_bg");
         _loc9_.width = 414;
         _loc9_.height = 135;
         _loc9_.x = 190;
         _loc9_.y = 245;
         this.addChild(_loc9_);
         var _loc10_:TextFormat = new TextFormat(TextFormatLib.format_0xFFB932_14px_songti.font,TextFormatLib.format_0xFFB932_14px_songti.size,TextFormatLib.format_0xFFB932_14px_songti.color);
         _loc10_.leading = 5;
         this.intro = addChild(new Label(Globalization.getString("teamModule.69"),_loc10_)) as Label;
         this.intro.x = 235;
         this.intro.y = 255;
         this.intro.width = 320;
         this.intro.wordWrap = true;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
      }
      
      public function doClose() : void
      {
         this.dispatchEvent(new Event(WindowEvent.Window_Close));
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         this.onWinClose && this.onWinClose();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamMopupAttackMediator.NAME);
         super.dispose();
      }
   }
}

