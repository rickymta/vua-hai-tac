package mvc.view
{
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SoulTips extends UISprite
   {
      
      private static var _ins:SoulTips;
      
      public var lblcount:Label;
      
      public var lblInfo:Label;
      
      public var split1:UISkin;
      
      private var bg:UISkin;
      
      public var data:Object;
      
      public function SoulTips()
      {
         super();
         this.init();
         this.isLive = false;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public static function get ins() : SoulTips
      {
         if(!_ins)
         {
            _ins = new SoulTips();
         }
         return _ins;
      }
      
      private function init() : void
      {
         this.bg = UIManager.getUISkin("info_bg");
         addChild(this.bg);
         this.bg.width = 145;
         this.split1 = UIManager.getUISkin("split_line2");
         addChild(this.split1);
         this.split1.width = 145;
         this.split1.y = 30;
         this.lblcount = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblcount.x = 5;
         this.lblcount.y = 7;
         addChild(this.lblcount);
         this.lblInfo = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblInfo.multiline = true;
         this.lblInfo.wordWrap = true;
         this.lblInfo.x = 5;
         this.lblInfo.y = 40;
         this.lblInfo.width = 135;
         addChild(this.lblInfo);
      }
      
      private function resetPos(param1:Number, param2:Number) : void
      {
         Core.topView.addChild(this);
         this.x = param1;
         this.y = param2 - this.height - 5;
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
      }
      
      public function show(param1:Object, param2:Number, param3:Number) : void
      {
         this.data = param1;
         this.lblcount.text = param1.count;
         this.lblInfo.text = param1.info;
         this.bg.height = this.lblInfo.y + this.lblInfo.textHeight + 10;
         this.resetPos(param2,param3);
      }
      
      public function hide() : void
      {
         this.data = null;
         this.parent && this.parent.removeChild(this);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

