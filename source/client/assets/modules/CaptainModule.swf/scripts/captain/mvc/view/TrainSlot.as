package captain.mvc.view
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.vassal.ITrainVassalProject;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TrainSlot extends UISprite
   {
      
      public static const TRAIN_VASSAL:String = "train_Vassal";
      
      private var lbl:Label;
      
      private var icon:Icon;
      
      private var bg:UISkin;
      
      public function TrainSlot()
      {
         super();
         this.buttonMode = true;
         this.mouseChildren = true;
         this.bg = UIManager.getUISkin("icon_bg");
         addChild(this.bg);
         this.lbl = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lbl.autoSize = "center";
         this.lbl.x = 0;
         this.lbl.y = 73;
         this.lbl.width = 70;
         this.lbl.height = 20;
         addChild(this.lbl);
         this.icon = new Icon();
         this.icon.setMask(68,68);
         this.icon.x = 1;
         this.icon.y = 1;
         addChild(this.icon);
         this.icon.setToolTip(Globalization.getString("sail.3"));
      }
      
      override public function set filters(param1:Array) : void
      {
         this.bg.filters = param1;
      }
      
      public function setData(param1:ITrainVassalProject) : void
      {
         this.name = param1.projectID.toString();
         this.lbl.text = param1.projectName;
         this.icon.setData(UrlManager.getTrainVassalUrl(param1.icon));
      }
   }
}

