package train.map.com
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISprite;
   import mmo.utils.GeneralUtil;
   import util.time.TimeManager;
   
   public class ClickIcon extends UISprite
   {
      
      private var _mc:MovieClip;
      
      private var _mc2:MovieClip;
      
      private var _mc3:MovieClip;
      
      private var _mc4:MovieClip;
      
      public function ClickIcon()
      {
         super();
         this._mc = AssetManager.getMc("townClickMc");
         this._mc.gotoAndStop(0);
         this._mc2 = AssetManager.getMc("TownFlowerEffect2");
         this._mc2.gotoAndStop(0);
         this._mc3 = AssetManager.getMc("TownFlowerEffect3");
         this._mc3.gotoAndStop(0);
         this._mc4 = AssetManager.getMc("TownFlowerEffect4");
         this._mc4.gotoAndStop(0);
         this.stop();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function play(param1:int, param2:int) : void
      {
         this.x = param1;
         this.y = param2;
         this.visible = true;
         this._mc.gotoAndPlay(0);
         var _loc3_:XML = XmlManager.townClickIconConfig.elements()[0];
         var _loc4_:String = _loc3_.@startTime.toString();
         var _loc5_:String = _loc3_.@endTime.toString();
         var _loc6_:Number = Number(TimeManager.getInstance().getTime());
         var _loc7_:Boolean = _loc6_ > GeneralUtil.parseDate(_loc4_).getTime() && _loc6_ < GeneralUtil.parseDate(_loc5_).getTime();
         var _loc8_:XML = XmlManager.townClickIconConfig.elements()[1];
         var _loc9_:String = _loc8_.@startTime.toString();
         var _loc10_:String = _loc8_.@endTime.toString();
         var _loc11_:Boolean = _loc6_ > GeneralUtil.parseDate(_loc9_).getTime() && _loc6_ < GeneralUtil.parseDate(_loc10_).getTime();
         var _loc12_:XML = XmlManager.townClickIconConfig.elements()[2];
         var _loc13_:String = _loc12_.@startTime.toString();
         var _loc14_:String = _loc12_.@endTime.toString();
         var _loc15_:Boolean = _loc6_ > GeneralUtil.parseDate(_loc13_).getTime() && _loc6_ < GeneralUtil.parseDate(_loc14_).getTime();
         if(_loc7_ || _loc11_ || _loc15_)
         {
            if(_loc11_)
            {
               this._mc3.gotoAndPlay(0);
               addChild(this._mc3);
            }
            else if(_loc7_)
            {
               this._mc2.gotoAndPlay(0);
               addChild(this._mc2);
            }
            else if(_loc15_)
            {
               this._mc4.gotoAndPlay(0);
               addChild(this._mc4);
            }
         }
         else
         {
            this._mc.gotoAndPlay(0);
            addChild(this._mc);
         }
         this.addEventListener(Event.ENTER_FRAME,this.onComplete);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:Boolean = Boolean(this._mc.parent) && this._mc.currentFrame == this._mc.totalFrames;
         var _loc3_:Boolean = Boolean(this._mc2.parent) && this._mc2.currentFrame == this._mc2.totalFrames;
         var _loc4_:Boolean = Boolean(this._mc3.parent) && this._mc3.currentFrame == this._mc3.totalFrames;
         var _loc5_:Boolean = Boolean(this._mc4.parent) && this._mc4.currentFrame == this._mc4.totalFrames;
         if(_loc2_ || _loc3_ || _loc4_ || _loc5_)
         {
            this.stop();
         }
      }
      
      public function stop() : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onComplete);
         this._mc.stop();
         this._mc2.stop();
         this._mc3.stop();
         this._mc4.stop();
         this._mc.parent && this._mc.parent.removeChild(this._mc);
         this._mc2.parent && this._mc2.parent.removeChild(this._mc2);
         this._mc3.parent && this._mc3.parent.removeChild(this._mc3);
         this._mc4.parent && this._mc4.parent.removeChild(this._mc4);
         this.visible = false;
      }
   }
}

