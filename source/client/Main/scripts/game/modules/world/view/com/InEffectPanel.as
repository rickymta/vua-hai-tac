package game.modules.world.view.com
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Linear;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class InEffectPanel extends UISprite
   {
      
      public static var cur:InEffectPanel;
      
      public static var time:Number = 1;
      
      private var lbl:Label;
      
      private var bg:UISkin;
      
      public function InEffectPanel()
      {
         super();
         this.bg = UIManager.getUISkin("copy_progressPanel");
         addChild(this.bg);
         this.lbl = new Label("",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl);
         this.lbl.y = 16;
         this.mouseEnabled = false;
         this.mouseChildren = false;
      }
      
      public static function show(param1:String) : InEffectPanel
      {
         var txt:String = param1;
         clear();
         cur = new InEffectPanel();
         cur.setTxt(txt);
         cur.alpha = 0;
         TweenLite.to(cur,time,{
            "alpha":1,
            "ease":Linear.easeNone,
            "onComplete":function():void
            {
               TweenLite.to(cur,time,{
                  "alpha":0,
                  "ease":Linear.easeNone,
                  "onComplete":clear
               });
            }
         });
         return cur;
      }
      
      public static function clear() : void
      {
         if(!cur)
         {
            return;
         }
         TweenLite.killTweensOf(cur);
         cur.parent && cur.parent.removeChild(cur);
         cur.dispose();
         cur = null;
      }
      
      public function setTxt(param1:String) : void
      {
         this.lbl.text = param1;
         this.lbl.x = this.bg.width - this.lbl.width >> 1;
      }
   }
}

