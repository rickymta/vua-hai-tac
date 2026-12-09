package astrolabe.mediator
{
   import astrolabe.compent.AstrolabeDowerButton;
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.AstrolabePlate;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AstrolabePlateMediator extends PirateMediator
   {
      
      public static const NAME:String = "AstrolabePlateMediator";
      
      private const mainPoint:Point = new Point(116,13);
      
      private const mainPointExt:Point = new Point(0,-10);
      
      private const dowerPoint:Object = {
         2:new Point(291,41),
         3:new Point(345,113),
         4:new Point(344,214),
         5:new Point(292,289),
         6:new Point(215,344),
         7:new Point(115,345),
         8:new Point(40,291),
         9:new Point(14,214),
         10:new Point(15,114),
         11:new Point(41,40)
      };
      
      private const dowerMcExcPoint:Object = {
         2:new Point(42,38),
         3:new Point(42,38),
         4:new Point(42,38),
         5:new Point(42,38),
         6:new Point(42,38),
         7:new Point(42,38),
         8:new Point(42,38),
         9:new Point(42,38),
         10:new Point(12,38),
         11:new Point(42,38)
      };
      
      private const dowerTextExcPoint:Object = {};
      
      public function AstrolabePlateMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      private function onInit() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.SC_ASTROLABE_INIT,NoticeConst.SC_ASTROLABE_CHANAGE_TRAY,NoticeConst.SC_ASTROLABE_UPGRADE_DOWER,NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,NoticeConst.SC_ASTROLABE_MOUNT,NoticeConst.SC_ASTROLABE_DEMOUNT]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.SC_ASTROLABE_INIT:
               this.doInit(param1.getBody());
               break;
            case NoticeConst.SC_ASTROLABE_CHANAGE_TRAY:
               this.resetButton(param1.getBody().currentId);
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_DOWER:
               this.resetButton(param1.getBody().currentId);
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_MAIN:
               this.resetButton(param1.getBody().currentId);
               break;
            case NoticeConst.SC_ASTROLABE_MOUNT:
               this.resetButton(param1.getBody() as int);
            case NoticeConst.SC_ASTROLABE_DEMOUNT:
               this.resetButton(param1.getBody() as int);
         }
      }
      
      private function playMcForNewTray(param1:Array) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:LoopTimeMovieClip = null;
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         for each(_loc2_ in param1)
         {
            if(_loc2_ != AstrolabeConst.MAIN_ID)
            {
               _loc3_ = new LoopTimeMovieClip(AssetManager.getMc("AstrolabeTrayActive" + _loc2_));
               _loc4_ = this.dowerPoint[_loc2_];
               _loc5_ = this.dowerMcExcPoint[_loc2_];
               _loc3_.x = _loc4_.x + _loc5_.x;
               _loc3_.y = _loc4_.y + _loc5_.y;
               (viewComponent as AstrolabePlate).addChild(_loc3_);
            }
         }
      }
      
      private function doInit(param1:Object = null) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:Point = null;
         var _loc6_:Vector.<AstrolabeNode> = null;
         var _loc7_:AstrolabeNode = null;
         var _loc8_:Point = null;
         var _loc9_:AstrolabeDowerButton = null;
         this.unInit();
         var _loc2_:AstrolabeDowerButton = new AstrolabeDowerButton(int(AstrolabeConst.MAIN_ID),true,this.mainPointExt);
         _loc2_.x = this.mainPoint.x;
         _loc2_.y = this.mainPoint.y;
         _loc2_.addEventListener(MouseEvent.CLICK,this.onMainBtn);
         (viewComponent as AstrolabePlate).mainBtn = _loc2_;
         (viewComponent as AstrolabePlate).addChild(_loc2_);
         _loc2_.selected = true;
         _loc2_.state = AstrolabeConst.HAD_ACTIVE;
         _loc2_.mount = false;
         var _loc3_:* = (viewComponent as AstrolabePlate).dowerBtns;
         for(_loc4_ in this.dowerPoint)
         {
            _loc5_ = this.dowerPoint[_loc4_] as Point;
            _loc6_ = MainData.getInstance().astrolabeData.trays[_loc4_] as Vector.<AstrolabeNode>;
            _loc7_ = null;
            if(_loc6_)
            {
               _loc7_ = _loc6_[0] as AstrolabeNode;
            }
            _loc8_ = this.dowerTextExcPoint[_loc4_];
            _loc9_ = new AstrolabeDowerButton(int(_loc4_),_loc6_ != null,_loc8_);
            _loc9_.x = _loc5_.x;
            _loc9_.y = _loc5_.y;
            _loc9_.state = _loc7_ == null ? int(AstrolabeConst.NOT_ACTIVE) : int(_loc7_.state);
            _loc9_.mount = false;
            _loc9_.addEventListener(MouseEvent.CLICK,this.onDowerBtn);
            _loc9_.addEventListener(MouseEvent.ROLL_OVER,this.onDowerBtnOver);
            _loc9_.addEventListener(MouseEvent.ROLL_OUT,this.onDowerBtnOut);
            (viewComponent as AstrolabePlate).dowerBtns.push(_loc9_);
            (viewComponent as AstrolabePlate).addChild(_loc9_);
         }
      }
      
      private function resetButton(param1:int) : void
      {
         var btn:AstrolabeDowerButton = null;
         var flag:Boolean = false;
         var temp:Function = null;
         var trayConfig:Vector.<AstrolabeNode> = null;
         var config:AstrolabeNode = null;
         var currentId:int = param1;
         temp = function():void
         {
            ((viewComponent as AstrolabePlate).mainBtn as AstrolabeDowerButton).selected = flag;
         };
         for each(btn in (viewComponent as AstrolabePlate).dowerBtns)
         {
            btn.setToolTip(AstrolabeUtill.getTipContent(btn.id));
            if(btn.id == currentId)
            {
               btn.selected = true;
            }
            else
            {
               btn.selected = false;
            }
            trayConfig = MainData.getInstance().astrolabeData.trays[btn.id];
            if(trayConfig)
            {
               config = trayConfig[0] as AstrolabeNode;
               btn.state = config.state;
               btn.mount = MainData.getInstance().astrolabeData.currentTrayId == btn.id;
            }
         }
         flag = currentId == AstrolabeConst.MAIN_ID;
         ((viewComponent as AstrolabePlate).mainBtn as AstrolabeDowerButton).selected = flag;
         setTimeout(temp,100);
      }
      
      private function init(param1:Array) : void
      {
      }
      
      protected function onMainBtn(param1:MouseEvent) : void
      {
         this.facade.sendNotification(NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,{
            "id":AstrolabeConst.MAIN_ID,
            "isMain":true
         });
      }
      
      protected function onDowerBtn(param1:MouseEvent) : void
      {
         var btn:AstrolabeDowerButton = null;
         var dowerXml:XML = null;
         var node:AstrolabeNode = null;
         var starXml:XML = null;
         var name:String = null;
         var arr:Array = null;
         var it:IBasicInterface = null;
         var color:uint = 0;
         var itemColor:String = null;
         var np:Point = null;
         var alertText:String = null;
         var event:MouseEvent = param1;
         btn = event.currentTarget as AstrolabeDowerButton;
         var config:AstrolabeNode = MainData.getInstance().astrolabeData.trays[btn.id][0] as AstrolabeNode;
         if(config.state == AstrolabeConst.NOT_ACTIVE)
         {
            return;
         }
         if(config.state == AstrolabeConst.COULD_ACTIVE)
         {
            dowerXml = XmlManager.trayDower.elements().(@giftastID == btn.id)[0];
            node = MainData.getInstance().astrolabeData.trays[btn.id][0];
            starXml = XmlManager.starts.elements().(@astId == node.id)[0];
            name = dowerXml.@name;
            arr = starXml.@openNeedCostItem.toString().split("|");
            it = arr.length == 2 ? ItemManager.getInstance().getItemTemplate(arr[0]) : null;
            color = 0;
            itemColor = null;
            if(it != null)
            {
               color = uint(ItemQualityInfo.getQualityColor(it.quality));
               itemColor = MessageReceive.parseColor(color);
            }
            if(arr.length == 2 && MainData.getInstance().bagData.userBag.numItems(int(arr[0])) < int(arr[1]))
            {
               np = new Point((Core.stgW >> 1) - 200,Core.stgH >> 1);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("Astrolabe.label.openNeedGoods2"),it.name,itemColor),
                  "point":np
               });
            }
            else
            {
               alertText = arr.length == 2 ? StringUtil.substitute(Globalization.getString("Astrolabe.label.openNeedGoods1"),name,it.name,arr[1],itemColor) : StringUtil.substitute(Globalization.getString("Astrolabe.label.isOpen"),name);
               PopUpCenter.confirmWin(alertText,function():void
               {
                  playerDowerMc(btn.id);
                  doDowerBtn(btn.id);
               },null,0,true);
            }
         }
         else
         {
            this.doDowerBtn(btn.id);
         }
      }
      
      private function playerDowerMc(param1:int) : void
      {
         var _loc2_:LoopTimeMovieClip = new LoopTimeMovieClip(AssetManager.getMc("AstrolabeTrayActive" + param1));
         var _loc3_:Point = this.dowerPoint[param1];
         var _loc4_:Point = this.dowerMcExcPoint[param1];
         _loc2_.x = _loc3_.x + _loc4_.x;
         _loc2_.y = _loc3_.y + _loc4_.y;
         (viewComponent as AstrolabePlate).addChild(_loc2_);
      }
      
      private function doDowerBtn(param1:int) : void
      {
         this.facade.sendNotification(NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,{
            "id":param1,
            "isMain":false
         });
      }
      
      protected function onDowerBtnOver(param1:MouseEvent) : void
      {
      }
      
      protected function onDowerBtnOut(param1:MouseEvent) : void
      {
      }
      
      protected function removeTrayTip() : void
      {
      }
      
      private function unInit() : void
      {
         var _loc1_:AstrolabeDowerButton = null;
         if(Boolean((viewComponent as AstrolabePlate).mainBtn) && Boolean((viewComponent as AstrolabePlate).contains((viewComponent as AstrolabePlate).mainBtn)))
         {
            (viewComponent as AstrolabePlate).removeChild((viewComponent as AstrolabePlate).mainBtn);
            (viewComponent as AstrolabePlate).mainBtn.removeEventListener(MouseEvent.CLICK,this.onMainBtn);
            (viewComponent as AstrolabePlate).mainBtn = null;
         }
         (viewComponent as AstrolabePlate).mainBtn = null;
         for each(_loc1_ in (viewComponent as AstrolabePlate).dowerBtns)
         {
            if((viewComponent as AstrolabePlate).contains(_loc1_))
            {
               _loc1_.removeEventListener(MouseEvent.CLICK,this.onDowerBtn);
               (viewComponent as AstrolabePlate).removeChild(_loc1_);
            }
         }
         (viewComponent as AstrolabePlate).dowerBtns.length = 0;
      }
   }
}

