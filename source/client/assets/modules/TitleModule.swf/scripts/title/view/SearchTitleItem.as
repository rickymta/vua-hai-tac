package title.view
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SearchTitleItem extends UISprite
   {
      
      private var label:Label;
      
      private var timeSK:UISkin;
      
      private var effecttitle:UISkin;
      
      private var propertySign:UISkin;
      
      public var titleId:int;
      
      public var selectUISkin:UISkin;
      
      public var focusSkin:UISkin;
      
      public function SearchTitleItem()
      {
         super();
         this.label = new Label("",TextFormatLib.format_0xFFED89_12px);
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(16711680,0);
         _loc1_.graphics.drawRect(-20,0,190,18);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
         this.label.x = 10;
         addChild(this.label);
         this.timeSK = UIManager.getUISkin("time");
         this.timeSK.x = 130;
         this.timeSK.visible = false;
         addChild(this.timeSK);
         this.effecttitle = UIManager.getUISkin("effecttitle");
         this.effecttitle.y = -2;
         this.effecttitle.x = 190;
         this.effecttitle.visible = false;
         addChild(this.effecttitle);
         this.propertySign = UIManager.getUISkin("title_property_bj");
         this.propertySign.y = -2;
         this.propertySign.x = 160;
         this.propertySign.visible = false;
         addChild(this.propertySign);
         this.selectUISkin = UIManager.getUISkin("list_select");
         this.selectUISkin.visible = false;
         addChild(this.selectUISkin);
         this.selectUISkin.setSize(245,22);
         this.focusSkin = UIManager.getUISkin("list_select");
         this.focusSkin.visible = false;
         addChild(this.focusSkin);
         this.focusSkin.setSize(245,22);
      }
      
      public function set data(param1:Object) : void
      {
         this.label.text = param1.toString();
      }
      
      public function islimitTime(param1:Boolean) : void
      {
         this.timeSK.visible = param1;
      }
      
      public function iseffecttitle(param1:Boolean) : void
      {
         this.effecttitle.visible = param1;
      }
      
      public function set hasProperty(param1:Boolean) : void
      {
         this.propertySign.visible = param1;
      }
   }
}

