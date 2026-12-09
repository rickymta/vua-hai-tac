package mvc.view
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ConvertWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ConvertWindow";
      
      public var convertMc:ConvertMc;
      
      public var convertGreenMc:ConvertGreenMc;
      
      public var tab:TabPane;
      
      public function ConvertWindow()
      {
         super(425,350);
         this.isLive = false;
         this.allowDrag = false;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.y = -12;
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("expeditionWorld.82"),Globalization.getString("expeditionWorld.83")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 12;
         pane.addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         this.convertMc = new ConvertMc();
         this.convertMc.x = -15;
         this.convertMc.y = 3;
         this.tab.addToTab(this.convertMc,0);
         this.convertGreenMc = new ConvertGreenMc();
         this.convertGreenMc.x = -15;
         this.convertGreenMc.y = 3;
         this.tab.addToTab(this.convertGreenMc,1);
      }
      
      override public function dispose() : void
      {
         if(this.convertMc.blue_MC)
         {
            this.convertMc.blue_MC.stop();
            this.convertMc.blue_MC = null;
         }
         if(this.convertMc.purple_MC)
         {
            this.convertMc.purple_MC.stop();
            this.convertMc.purple_MC = null;
         }
      }
   }
}

