package union.view.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UnionTechSprite extends ItemRender
   {
      
      public var icon:AutoLoadBmp;
      
      public var bg:UISkin;
      
      public var btnUpLevel:Button;
      
      public var lblName:Label;
      
      public var lblLevel:Label;
      
      public var lblProValue:Label;
      
      public var lblCostExpValue:Label;
      
      public var lblExp:Label;
      
      public var split:UISkin;
      
      public var bg1:UISkin;
      
      public var upSprite:UISprite;
      
      private var showData:Object = {};
      
      public var unionSkillPoint:int;
      
      public function UnionTechSprite()
      {
         super();
         this.showData = {};
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         addChild(_loc1_);
         _loc1_.setSize(200,85);
         this.bg = UIManager.getUISkin("icon_bg");
         addChild(this.bg);
         this.bg.y = 8;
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
         this.split.width = 120;
         this.upSprite = new UISprite();
         addChild(this.upSprite);
         this.btnUpLevel = new Button(Globalization.getString("Gl.15"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnUpLevel.setTextOffset(0,-2);
         this.upSprite.addChild(this.btnUpLevel);
         this.lblName = new Label("name",TextFormatLib.format_0xffb932_12px);
         addChild(this.lblName);
         this.lblName.mouseEnabled = false;
         this.lblLevel = new Label("9999",TextFormatLib.format_verdana_0xffed89_12px);
         addChild(this.lblLevel);
         this.lblLevel.mouseEnabled = false;
         this.lblProValue = new Label("+0.05%",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblProValue);
         this.lblExp = new Label(Globalization.getString("unionTechSkill.2"),TextFormatLib.format_0xFFFFFF_12px);
         addChild(this.lblExp);
         this.lblCostExpValue = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         addChild(this.lblCostExpValue);
         this.icon.x = 7;
         this.icon.y = 6;
         this.split.x = 74;
         this.split.y = 27;
         this.bg1.x = 9;
         this.bg1.y = 51 + 9;
         this.lblName.x = 79;
         this.lblName.y = 7;
         this.lblProValue.x = this.lblName.x + 66;
         this.lblProValue.y = this.lblName.y;
         this.upSprite.x = 95;
         this.upSprite.y = 45 + 12;
         this.lblLevel.x = 11;
         this.lblLevel.y = 50 + 9;
         this.lblExp.x = this.lblName.x;
         this.lblExp.y = this.split.y + 6;
         this.lblCostExpValue.x = this.lblName.x + 66 + 7;
         this.lblCostExpValue.y = this.lblExp.y;
         this.bg.x = 7;
         this.bg.y = 6;
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(183,0));
         UnionTechToolTip.ins.show(this.showData,_loc2_.x,_loc2_.y);
      }
      
      private function mouseOut(param1:Event) : void
      {
         UnionTechToolTip.ins.hide();
      }
      
      public function getDatas() : Array
      {
         return [data.id,data.lv];
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var imdid:int = 0;
         var addValue:int = 0;
         var isPercent:int = 0;
         var curIntValue:String = null;
         var curStr:String = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         this.data = data;
         xml = XmlManager.unionSkillXml.elements().(@id == this.data.id)[0];
         imdid = int(xml.@iconid);
         addValue = int(xml.@addition);
         isPercent = int(xml.@isRate);
         this.icon.setUrl(UrlManager.getUnionSkillIconUrl(imdid));
         this.lblName.text = xml.@name;
         this.lblLevel.text = data.lv;
         if(isPercent == 1)
         {
            curIntValue = Number(Number(int(addValue * data.lv) / 10000) * 100).toFixed(2);
            curStr = StringUtil.substitute(Globalization.getString("unionTechSkill.1"),curIntValue);
            this.lblProValue.text = curStr + "%";
            this.lblProValue.x = this.lblName.x + 66 + 5;
         }
         else
         {
            this.lblProValue.text = StringUtil.substitute(Globalization.getString("unionTechSkill.1"),int(addValue * data.lv));
            this.lblProValue.x = this.lblName.x + 66;
         }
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
         dataXml = XmlManager.unionSkillXml.elements().(@id == id)[0] as XML;
         dataCostXml = XmlManager.costConf.elements().(@id == dataXml.@costid)[0] as XML;
         if(dataCostXml.hasOwnProperty("@data_" + nextLevel) && dataCostXml["@data_" + nextLevel] != "")
         {
            c = dataCostXml["@data_" + nextLevel].split(",");
            str = "";
            time = int(c[5]);
            if(int(c[2]))
            {
               this.lblCostExpValue.text = String(c[2]);
               if(ModuleData.unionSkillPoint < c[2])
               {
                  this.btnUpLevel.enabled = false;
               }
            }
            if(MainData.getInstance().groupData.roleModle.level < c[0])
            {
               this.upSprite.setToolTip(Globalization.getString("unionTechSkill.3"));
               this.btnUpLevel.enabled = false;
            }
         }
         else
         {
            this.btnUpLevel.enabled = false;
         }
      }
   }
}

