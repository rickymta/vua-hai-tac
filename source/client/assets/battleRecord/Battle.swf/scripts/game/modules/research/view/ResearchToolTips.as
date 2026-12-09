package game.modules.research.view
{
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import util.Globalization;
   
   public class ResearchToolTips extends UISprite
   {
      
      private static var _ins:ResearchToolTips;
      
      public var lblName:Label;
      
      public var lblLevel:Label;
      
      public var lblDesc:MultiLabel;
      
      public var lblTimer:Label;
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var split1:UISkin;
      
      public var split2:UISkin;
      
      public var split3:UISkin;
      
      public var lblConsumption:Label;
      
      public var lblLimit:Label;
      
      private var bg:UISkin;
      
      public var data:Object;
      
      public function ResearchToolTips()
      {
         super();
         this.init();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public static function get ins() : ResearchToolTips
      {
         if(!_ins)
         {
            _ins = new ResearchToolTips();
         }
         return _ins;
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         addChild(_loc1_);
         _loc1_.width = 153;
         this.split1 = UIManager.getUISkin("split_line2");
         addChild(this.split1);
         this.split1.width = 140;
         this.split2 = UIManager.getUISkin("split_line2");
         addChild(this.split2);
         this.split2.width = 140;
         this.split3 = UIManager.getUISkin("split_line2");
         addChild(this.split3);
         this.split3.width = 140;
         this.lblName = new Label("name",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblName);
         this.lblLevel = new Label("level",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblLevel);
         this.lblDesc = new MultiLabel(130,0,TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblDesc);
         this.lblDesc.text = "每升一级增加10点物理攻击力每升一级增加10点物理攻击力";
         this.lblDesc.filters = [FilterLib.glow_0x272727];
         this.lbl1 = new Label(Globalization.getString("Gl.17"),TextFormatLib.format_0xFFFFFF_12px);
         addChild(this.lbl1);
         this.lbl2 = new Label(Globalization.getString("Gl.18"),TextFormatLib.format_0xFFFFFF_12px);
         addChild(this.lbl2);
         this.lblTimer = new Label("00:00:00",TextFormatLib.format_verdana_0x00a8ff_12px);
         addChild(this.lblTimer);
         this.lblConsumption = new Label(Globalization.getString("Gl.19"),TextFormatLib.format_0xFF2A00_12);
         addChild(this.lblConsumption);
         this.lblLimit = new Label(Globalization.getString("Gl.20"),TextFormatLib.format_0xFF2A00_12);
         addChild(this.lblLimit);
         this.lblName.x = 13;
         this.lblName.y = 5;
         this.lblDesc.x = 11;
         this.lblDesc.y = 50;
         this.lblLevel.x = 13;
         this.lblLevel.y = 24;
         this.split3.x = 6;
         this.split3.y = 102;
         this.lbl2.x = 11;
         this.lbl2.y = 157;
         this.split1.x = 6;
         this.split1.y = 46;
         this.lblConsumption.x = 38;
         this.lblConsumption.y = 199;
         this.split2.x = 6;
         this.split2.y = 152;
         this.lbl1.x = 13;
         this.lbl1.y = 107;
         this.lblTimer.x = 39;
         this.lblTimer.y = 127;
         this.lblLimit.x = 38;
         this.lblLimit.y = 177;
         _loc1_.height = 234;
      }
      
      private function resetPos(param1:Number, param2:Number) : void
      {
         Core.topView.addChild(this);
         this.x = param1;
         this.y = param2;
         if(this.y + this.height > Core.stgH)
         {
            this.y = Core.stgH - this.height;
         }
         if(this.x + this.width > Core.stgW)
         {
            this.x = Core.stgW - this.width;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
      }
      
      public function show(param1:Object, param2:Number, param3:Number) : void
      {
         this.data = param1;
         this.lblName.text = param1.name;
         this.lblLevel.text = "Lv." + param1.level;
         this.lblDesc.text = param1.desc;
         this.lblConsumption.text = param1.need;
         this.lblLimit.text = param1.limit;
         this.lblTimer.text = param1.time;
         this.resetPos(param2,param3);
      }
      
      public function hide() : void
      {
         this.data = null;
         this.parent && this.parent.removeChild(this);
      }
   }
}

