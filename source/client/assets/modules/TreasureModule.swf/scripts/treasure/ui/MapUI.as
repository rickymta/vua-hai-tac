package treasure.ui
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.xmlParsers.treasure.Treasure;
   import game.xmlParsers.treasure.TreasureManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import treasure.events.TreasureEvent;
   import util.Globalization;
   
   public class MapUI extends Sprite
   {
      
      public static const GOLDOPENMAP_EVENT:String = "goldOpenMapEvent";
      
      public var index:uint = 0;
      
      public var treasureId:int;
      
      public var lblName:Label;
      
      public var lblLimitLevel:Label;
      
      public var ico:Icon;
      
      public var border:UISkin;
      
      public var shadow:Sprite;
      
      public var btn_open:Button;
      
      public function MapUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("image_bg");
         _loc1_.width = 85;
         _loc1_.height = 85;
         this.addChild(_loc1_);
         this.border = UIManager.getUISkin("image_bg_selected");
         this.border.width = 85;
         this.border.height = 85;
         this.addChild(this.border);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px_center,null,false);
         this.lblName.width = 85;
         addChild(this.lblName);
         this.ico = new Icon();
         this.ico.x = 2;
         this.ico.y = 20;
         addChild(this.ico);
         this.shadow = new Sprite();
         this.shadow.graphics.beginFill(0,0.5);
         this.shadow.graphics.drawRect(0,0,80,60);
         this.shadow.y = 20;
         this.shadow.x = 2;
         this.shadow.visible = true;
         addChild(this.shadow);
         this.lblLimitLevel = new Label("",TextFormatLib.format_0x00FF00_12px_center,null,false);
         this.lblLimitLevel.y = 55;
         this.lblLimitLevel.width = 90;
         this.lblLimitLevel.height = 20;
         addChild(this.lblLimitLevel);
         this.btn_open = new Button(Globalization.getString("treasure.17"),TextFormatLib.format_0xFFB932_12px,68);
         this.btn_open.x = 10;
         this.btn_open.y = 55;
         this.btn_open.visible = false;
         addChild(this.btn_open);
         this.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!this.shadow.visible)
         {
            this.dispatchEvent(new TreasureEvent(TreasureEvent.SELECT_TREASURE_MAP,this.treasureId));
         }
         if(param1.target == this.btn_open)
         {
            if(this.btn_open.filters.length != 0)
            {
               return;
            }
            dispatchEvent(new DataEvent(GOLDOPENMAP_EVENT,true,false,this.index + "_" + this.treasureId));
         }
      }
      
      public function setContent(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:* = undefined;
         this.lblLimitLevel.text = "";
         var _loc6_:Treasure = TreasureManager.getTreasure(param1);
         if(param3 < _loc6_.openLevel)
         {
            this.lblLimitLevel.text = StringUtil.substitute(Globalization.getString("treasure.8"),_loc6_.openLevel);
            this.shadow.visible = false;
         }
         else
         {
            this.lblLimitLevel.text = "";
            _loc7_ = Boolean(_loc6_.treasureLevel == 5 && param5 >= 4 && this.index > param2);
            if(_loc7_)
            {
               this.btn_open.visible = true;
               _loc8_ = Boolean(_loc6_.treasureLevel == 5 && param4 != 0 && this.index > param2);
               if(!_loc8_)
               {
                  this.btn_open.setToolTip(Globalization.getString("treasure.26"));
                  this.btn_open.filters = [FilterLib.enbaleFilter];
               }
               else
               {
                  this.btn_open.unSetToolTip();
                  this.btn_open.filters = [];
               }
            }
         }
         this.lblName.text = _loc6_.name;
         this.ico.setData(UrlManager.getTreasureMapUrl(_loc6_.icoUrl));
         this.shadow.visible = true;
         this.border.visible = false;
         this.treasureId = param1;
         if(this.index == param2)
         {
            this.shadow.visible = false;
         }
         else
         {
            this.shadow.visible = true;
         }
      }
   }
}

