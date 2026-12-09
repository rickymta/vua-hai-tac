package game.modules.research.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.rooms.RoomsLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ItemSprite extends ItemRender
   {
      
      public var icon:AutoLoadBmp;
      
      public var bg:UISkin;
      
      public var btnUpLevel:Button;
      
      public var lblName:Label;
      
      public var lblLevel:Label;
      
      public var split:UISkin;
      
      public var bg1:UISkin;
      
      public var upSprite:UISprite;
      
      private var showData:Object = {};
      
      public function ItemSprite()
      {
         super();
         this.showData = {};
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         addChild(_loc1_);
         _loc1_.setSize(183,74);
         this.bg = UIManager.getUISkin("icon_bg");
         addChild(this.bg);
         this.bg.y = 2;
         this.bg.x = 2;
         this.icon = new AutoLoadBmp();
         addChild(this.icon);
         this.icon.x = this.bg.x;
         this.icon.y = this.bg.y;
         this.bg1 = UIManager.getUISkin("pane_normal");
         addChild(this.bg1);
         this.bg1.setSize(37,16);
         this.split = UIManager.getUISkin("split_line2");
         addChild(this.split);
         this.split.width = 102;
         this.split.x = 74;
         this.upSprite = new UISprite();
         addChild(this.upSprite);
         this.btnUpLevel = new Button(Globalization.getString("Gl.15"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnUpLevel.setTextOffset(0,-2);
         this.upSprite.addChild(this.btnUpLevel);
         this.lblName = new Label("name",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblName);
         this.lblName.mouseEnabled = false;
         this.lblLevel = new Label("9999",TextFormatLib.format_verdana_0xffed89_12px);
         addChild(this.lblLevel);
         this.lblLevel.mouseEnabled = false;
         this.icon.x = 2;
         this.icon.y = 2;
         this.split.x = 75;
         this.split.y = 34;
         this.bg1.x = 4;
         this.bg1.y = 54;
         this.lblName.x = 99;
         this.lblName.y = 7;
         this.upSprite.x = 91;
         this.upSprite.y = 45;
         this.lblLevel.x = 7;
         this.lblLevel.y = 53;
         this.bg.x = 2;
         this.bg.y = 2;
         this.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         this.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(183,0));
         ResearchToolTips.ins.show(this.showData,_loc2_.x,_loc2_.y);
      }
      
      private function mouseOut(param1:Event) : void
      {
         ResearchToolTips.ins.hide();
      }
      
      public function getDatas() : Array
      {
         return [data.id,data.lv];
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var imdid:int = 0;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         this.data = data;
         xml = XmlManager.sci_techConf.elements().(@id == this.data.id)[0];
         imdid = int(xml.@iconid);
         this.icon.setUrl(UrlManager.getTechIconUrl(imdid));
         this.lblName.text = xml.@name;
         this.lblLevel.text = data.lv;
         this.showData.name = this.lblName.text;
         this.showData.level = data.lv;
         this.showData.desc = xml.@desc;
         this.updateState(data);
      }
      
      public function update() : void
      {
         this.setData(this.data);
      }
      
      private function updateState(param1:Object) : void
      {
         var id:int = 0;
         var curLevel:int = 0;
         var nextLevel:int = 0;
         var dataXml:XML = null;
         var dataCostXml:XML = null;
         var c:Array = null;
         var str:String = null;
         var time:int = 0;
         var data:Object = param1;
         id = int(data.id);
         curLevel = int(data.lv);
         nextLevel = curLevel + 1;
         this.btnUpLevel.enabled = true;
         this.upSprite.unSetToolTip();
         dataXml = XmlManager.sci_techConf.elements().(@id == id)[0] as XML;
         dataCostXml = XmlManager.costConf.elements().(@id == dataXml.@costid)[0] as XML;
         if(dataCostXml.hasOwnProperty("@data_" + nextLevel) && dataCostXml["@data_" + nextLevel] != "")
         {
            c = dataCostXml["@data_" + nextLevel].split(",");
            str = "";
            time = int(c[5]);
            if(int(c[1]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.215"),c[1]);
               if(MainData.getInstance().userData.belly_num < c[1])
               {
                  this.btnUpLevel.enabled = false;
               }
            }
            else if(int(c[2]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.216"),c[2]);
               if(MainData.getInstance().userData.experience_num < c[2])
               {
                  this.btnUpLevel.enabled = false;
               }
            }
            else if(int(c[3]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.217"),c[3]);
               if(MainData.getInstance().userData.food_num < c[3])
               {
                  this.btnUpLevel.enabled = false;
               }
            }
            else if(int(c[4]))
            {
               str = StringUtil.substitute(Globalization.getString("Globalization.218"),c[4]);
               if(MainData.getInstance().userData.gold_num < c[4])
               {
                  this.btnUpLevel.enabled = false;
               }
            }
            if(!MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.STUDY_ROOM) || MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.STUDY_ROOM).level < c[0])
            {
               this.upSprite.setToolTip(Globalization.getString("Gl.16"));
               this.btnUpLevel.enabled = false;
            }
            this.showData.need = str;
            this.showData.limit = StringUtil.substitute(Globalization.getString("Globalization.219"),c[0]);
            this.showData.time = CountTimer.formatTime(c[5],CountTimer.showType_hour_minutes_seconds);
         }
         else
         {
            this.showData.need = "";
            this.showData.limit = Globalization.getString("Globalization.244");
            this.showData.time = "00:00:00";
            this.btnUpLevel.enabled = false;
         }
         if(ResearchToolTips.ins.data == this.showData)
         {
            this.mouseOver(null);
         }
      }
   }
}

