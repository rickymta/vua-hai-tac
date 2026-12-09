package game.modules.world.view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class TownMovePanel extends UISprite
   {
      
      public static const TownMove_Complete:String = "TownMovePanel_TownMove_Complete";
      
      private var key:String = "WORLDMAPTOWNMOVE_";
      
      private var mc:MovieClip;
      
      private var fn:Function;
      
      private var townid:int;
      
      public function TownMovePanel()
      {
         super();
      }
      
      public function showMove(param1:int, param2:Function) : void
      {
         this.fn = param2;
         this.townid = param1;
         this.play(this.key + XmlManager.townConf[param1].@moveEffectId);
      }
      
      private function play(param1:String) : void
      {
         var mcKey:String = param1;
         this.mc = AssetManager.getMc(mcKey);
         addChild(this.mc);
         Core.frameAdv.delayedCall(this.mc.totalFrames,function():void
         {
            mc.parent && mc.parent.removeChild(mc);
            mc.stop();
            mc = null;
            if(Boolean(fn))
            {
               fn.call(null,townid);
            }
         });
         this.mc.play();
      }
      
      override public function dispose() : void
      {
         if(this.mc)
         {
            this.mc.parent && this.mc.parent.removeChild(this.mc);
            this.mc.stop();
            this.mc = null;
         }
         super.dispose();
      }
   }
}

