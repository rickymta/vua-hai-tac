package astrolabe.view
{
   import astrolabe.view.tips.MainStarTips;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class MianStar extends ItemRender
   {
      
      private var index:int;
      
      private var id:String;
      
      private var coord:Point;
      
      private var starXMl:XML;
      
      private var background:UISkin;
      
      private var starMC:MovieClip;
      
      private var tip:UISprite;
      
      public function MianStar()
      {
         super();
         this.tip = new UISprite();
         addChild(this.tip);
         this.starMC = AssetManager.getMc("AstrolabeStartIcon");
         this.starMC.x = 19;
         this.starMC.y = 24;
         this.starMC.visible = false;
         this.tip.addChild(this.starMC);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         this.id = data.id;
         this.index = data.index;
         this.coord = data.coord as Point;
         this.starXMl = XmlManager.starts.elements().(@astId == this.id)[0];
         this.x = this.coord.x;
         this.y = this.coord.y;
         this.background && this.tip.removeChild(this.background);
         this.background = UIManager.getUISkin("AstrolabeStart_" + this.starXMl.@astImg);
         this.tip.addChildAt(this.background,0);
         this.tip.addEventListener(MouseEvent.ROLL_OUT,this.roll_out1);
         this.tip.addEventListener(MouseEvent.ROLL_OVER,this.roll_over1);
      }
      
      protected function roll_over1(param1:MouseEvent) : void
      {
         MainStarTips.instance.show({
            "id":this.id,
            "index":this.index,
            "starXMl":this.starXMl,
            "tipPoint":this.localToGlobal(new Point(41,0))
         });
      }
      
      protected function roll_out1(param1:MouseEvent) : void
      {
         MainStarTips.instance.hide();
      }
      
      public function upDataState(param1:int) : void
      {
         if(param1 > this.index)
         {
            this.starMC.visible = true;
            this.starMC.gotoAndPlay(0);
            this.filters = [];
         }
         else
         {
            this.starMC.visible = false;
            this.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function playMC() : void
      {
         var mc:MovieClip = null;
         mc = AssetManager.getMc("AstrolabeStartShow");
         this.addChild(mc);
         mc.mouseChildren = false;
         mc.mouseEnabled = false;
         mc.x = 19;
         mc.y = 24;
         mc.addFrameScript(mc.totalFrames - 1,function():void
         {
            mc.parent && mc.parent.removeChild(mc);
         });
      }
      
      public function clear() : void
      {
      }
   }
}

