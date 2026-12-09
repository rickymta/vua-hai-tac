package ServiceChallengeGuildWorship.view
{
   import ServiceChallengeGuildWorship.mediator.CrossServerGuildWorshipTreatMediator;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CrossGuildWorshipTreat extends PopUpWindow
   {
      
      public static const NAME:String = "CrossGuildWorshipTreat";
      
      private var bgUp:UISkin;
      
      private var bgDown:UISkin;
      
      private var explainLabel:Label;
      
      public var topList:List;
      
      public var list:TileList;
      
      public function CrossGuildWorshipTreat()
      {
         super(750,460);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("challengeGuildWorshipUi20").bitmapData);
         this.bgUp = UIManager.getUISkin("group_bg");
         this.bgUp.setSize(730,185);
         this.bgUp.x = 10;
         this.bgUp.y = 36;
         this.addChild(this.bgUp);
         this.bgDown = UIManager.getUISkin("group_bg");
         this.bgDown.setSize(730,210);
         this.bgDown.x = 10;
         this.bgDown.y = 230;
         this.addChild(this.bgDown);
         this.topList = new List(660,18,new ClassFactory(CrossGuildTreatTopItem),2);
         this.topList.x = 15;
         this.topList.y = 50;
         this.topList.canFouces = false;
         this.topList.canSelected = false;
         this.addChild(this.topList);
         this.list = new TileList(230,184,new ClassFactory(CrossGuildTreatItem),3,0,5);
         this.list.x = 25;
         this.list.y = 236;
         this.list.canFouces = false;
         this.list.canSelected = false;
         this.addChild(this.list);
         this.explainLabel = new Label(Globalization.getString("ChallageGuildMatch.36"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         this.explainLabel.x = 306;
         this.explainLabel.y = 410;
         this.addChild(this.explainLabel);
         AppFacade.instance.registerMediator(new CrossServerGuildWorshipTreatMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CrossServerGuildWorshipTreatMediator.NAME);
      }
   }
}

