package game.modules
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.utils.AutoLoadMovieClip;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TipsMediator extends Mediator
   {
      
      public static const NAME:String = "TipsMediator_TipsMediator";
      
      private var oldLevel:int;
      
      private var hasPlay:Boolean = false;
      
      private var arrMc:Array = [];
      
      private var curY:Number;
      
      private var curMc:Object;
      
      private var key:uint;
      
      private const points:Dictionary = new Dictionary();
      
      public function TipsMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AutoLoadMovieClip = null;
         switch(param1.getName())
         {
            case NoticeConst.SHOWTIPS_MC:
               this.startPlay(param1.getBody());
               break;
            case NoticeConst.ROLE_LEVEL_CHANGE:
               _loc2_ = new AutoLoadMovieClip();
               _loc2_.setData("MC_UPLEVEL",UrlManager.getMcUrl("MC_UPLEVEL"));
               sendNotification(NoticeConst.SHOWTIPS_MC,_loc2_);
               sendNotification(NoticeConst.HERO_UPLEVEL);
               this.upLevel();
         }
      }
      
      private function upLevel() : void
      {
         var level:int = 0;
         var xmllist:XMLList = null;
         level = MainData.getInstance().groupData.roleModle.level;
         xmllist = XmlManager.sci_techConf.elements().(@openlevel == level);
         if(xmllist.length())
         {
            sendNotification(NoticeConst.NEW_TECH);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SHOWTIPS_MC,NoticeConst.ROLE_LEVEL_CHANGE];
      }
      
      private function showTipsLoadMc(param1:AutoLoadMovieClip) : void
      {
         this.curMc = param1;
         param1.mouseChildren = false;
         param1.mouseEnabled = false;
         param1.play();
         Core.topView.addChild(param1);
         param1.addEventListener(AutoLoadMovieClip.event_playComplete,this.autoLoadComplete);
         if(param1.loaded)
         {
            this.updatePos(param1);
         }
         else
         {
            param1.addEventListener(IOErrorEvent.IO_ERROR,this.autoLoadComplete);
            param1.addEventListener(AutoLoadMovieClip.event_loadComplete,this.loadComplete);
         }
      }
      
      private function loadComplete(param1:Event) : void
      {
         this.updatePos(param1.currentTarget as DisplayObject);
      }
      
      private function autoLoadComplete(param1:Event) : void
      {
         this.curMc = null;
         var _loc2_:AutoLoadMovieClip = param1.target as AutoLoadMovieClip;
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         _loc2_.dispose();
         this.hasPlay = false;
         this.playNext();
      }
      
      public function startPlay(param1:Object) : void
      {
         var _loc2_:* = null;
         if(!(param1 is AutoLoadMovieClip || param1 is MovieClip) && Boolean(param1.mc))
         {
            _loc2_ = param1.mc;
         }
         if(param1 is DisplayObject)
         {
            _loc2_ = param1;
            param1 = {"mc":param1};
         }
         if(param1.mc is MovieClip)
         {
            _loc2_ = param1.mc;
            MovieClip(param1.mc).stop();
         }
         if(Boolean(_loc2_) && Boolean(param1.point) && param1.point is Point)
         {
            this.points[_loc2_] = param1.point;
         }
         this.arrMc.push(param1);
         if(Boolean(param1.isClear) && this.hasPlay)
         {
            this.endPlay();
         }
         else if(!this.hasPlay)
         {
            this.playNext();
         }
      }
      
      private function playNext() : void
      {
         if(!this.arrMc.length)
         {
            return;
         }
         var _loc1_:Object = this.arrMc.shift();
         this.hasPlay = true;
         this.curY = _loc1_.hasOwnProperty("posy") ? Number(_loc1_.posy) : 0.4;
         if(_loc1_.mc is AutoLoadMovieClip)
         {
            this.showTipsLoadMc(_loc1_.mc as AutoLoadMovieClip);
         }
         else if(_loc1_.mc is MovieClip)
         {
            this.showTipsMc(_loc1_.mc as MovieClip);
         }
      }
      
      private function endPlay() : void
      {
         if(!this.curMc)
         {
            return;
         }
         if(this.curMc is AutoLoadMovieClip)
         {
            EventDispatcher(this.curMc).dispatchEvent(new Event(AutoLoadMovieClip.event_playComplete));
         }
         else if(this.curMc is MovieClip)
         {
            this.playEnd(this.curMc as MovieClip);
         }
      }
      
      private function showTipsMc(param1:MovieClip) : void
      {
         this.curMc = param1;
         Core.frameAdv.clearForId(this.key);
         this.key = Core.frameAdv.delayedCall(param1.totalFrames,this.playEnd,[param1]);
         Core.topView.addChild(param1);
         param1.play();
         this.updatePos(param1);
      }
      
      private function updatePos(param1:DisplayObject) : void
      {
         var _loc2_:Point = null;
         if(this.points[param1])
         {
            _loc2_ = this.points[param1];
            delete this.points[param1];
         }
         if(_loc2_ == null)
         {
            _loc2_ = new Point(Core.stgW >> 1,Core.stgH * this.curY);
         }
         param1.x = _loc2_.x;
         param1.y = _loc2_.y;
      }
      
      private function playEnd(param1:MovieClip) : void
      {
         this.curMc = null;
         Core.frameAdv.clearForId(this.key);
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         param1.stop();
         this.hasPlay = false;
         this.playNext();
      }
   }
}

