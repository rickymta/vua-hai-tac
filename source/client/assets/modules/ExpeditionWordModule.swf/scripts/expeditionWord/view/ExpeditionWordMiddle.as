package expeditionWord.view
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Mouse;
   import flash.ui.MouseCursor;
   import flash.ui.MouseCursorData;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ExpeditionWordMiddle extends UISprite
   {
      
      public static const NAME:String = "ExpeditionWordMiddle";
      
      private var _headerMc:MovieClip;
      
      private var _listMC:MovieClip;
      
      private var sp:UISprite;
      
      private var bg:UISkin;
      
      private var levelTxt:Label;
      
      private var showMC1:MovieClip;
      
      public var curId:int = 0;
      
      private var curHero:int;
      
      public function ExpeditionWordMiddle()
      {
         super();
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.bg = UIManager.getUISkin("info_bg");
         this.sp.addChild(this.bg);
         this.levelTxt = new Label();
         this.levelTxt.x = 5;
         this.levelTxt.y = 5;
         this.sp.addChild(this.levelTxt);
      }
      
      public function initListMc(param1:int, param2:int) : void
      {
         this.curHero = param1;
         if(this._listMC)
         {
            this._listMC.stop();
            this._listMC.parent && this._listMC.parent.removeChild(this._listMC);
            this._listMC = null;
         }
         this._listMC = AssetManager.getMc("world.HeroBoats");
         addChildAt(this._listMC,0);
         if(param2 > 0 && param1 == 29)
         {
            this.initAll(param1 + 1);
         }
         else
         {
            this.initAll(param1);
         }
         if(!(param2 > 0 && param1 == 29))
         {
            this.addHeroToTown(param1);
         }
      }
      
      private function initAll(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._listMC.numChildren)
         {
            _loc3_ = param1 % 10 == 0 ? int(Math.ceil((param1 + 1) / 10) * 10) : int(Math.ceil(param1 / 10) * 10);
            if(_loc2_ > _loc3_ - 1)
            {
               _loc4_ = this._listMC.getChildByName("boat" + _loc2_) as MovieClip;
               _loc4_["id"] = _loc4_.name.substr(4,2);
               if(_loc2_ % 2 != 0)
               {
                  _loc4_.boxPrize.stop();
                  _loc4_.shuibo.stop();
                  _loc4_.buttonMode = true;
               }
               else
               {
                  _loc4_.buttonMode = false;
               }
               _loc4_.visible = false;
               _loc2_++;
            }
            else if(param1 > _loc2_)
            {
               _loc4_ = this._listMC.getChildByName("boat" + _loc2_) as MovieClip;
               _loc4_["id"] = _loc4_.name.substr(4,2);
               _loc4_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
               _loc4_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
               _loc4_.addEventListener(MouseEvent.CLICK,this.indexMouseClick);
               if(_loc2_ % 2 != 0)
               {
                  _loc4_.boxPrize.gotoAndStop(2);
                  _loc4_.shuibo.play();
                  _loc4_.buttonMode = true;
               }
               else
               {
                  _loc4_.buttonMode = false;
               }
               _loc2_++;
            }
            else if(param1 == _loc2_)
            {
               _loc4_ = this._listMC.getChildByName("boat" + _loc2_) as MovieClip;
               _loc4_["id"] = _loc4_.name.substr(4,2);
               if(_loc2_ % 2 != 0)
               {
                  _loc4_.boxPrize.play();
                  _loc4_.shuibo.play();
                  _loc4_.buttonMode = true;
               }
               else
               {
                  _loc4_.buttonMode = false;
               }
               _loc4_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
               _loc4_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
               _loc4_.addEventListener(MouseEvent.CLICK,this.mouseClick);
               _loc2_++;
            }
            else
            {
               _loc4_ = this._listMC.getChildByName("boat" + _loc2_) as MovieClip;
               _loc4_["id"] = _loc4_.name.substr(4,2);
               if(_loc2_ % 2 != 0)
               {
                  _loc4_.boxPrize.gotoAndStop(1);
                  _loc4_.shuibo.play();
                  _loc4_.buttonMode = true;
               }
               else
               {
                  _loc4_.buttonMode = false;
               }
               _loc4_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
               _loc4_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
               _loc4_.addEventListener(MouseEvent.CLICK,this.cannotMouseClick);
               _loc2_++;
            }
         }
      }
      
      private function cannotMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@tips).split(",");
         if(int(param1.currentTarget.id) % 2 == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("expeditionWorld.24"),_loc3_[param1.currentTarget.id - 1]),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("expeditionWorld.23"),_loc3_[param1.currentTarget.id - 1]),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function indexMouseClick(param1:MouseEvent) : void
      {
         if(int(param1.currentTarget.id) % 2 == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.22"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("expeditionWorld.21"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         this.sp.visible = false;
         if(int(param1.currentTarget.id) % 2 == 0)
         {
            Mouse.cursor = MouseCursor.AUTO;
         }
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc4_:MouseCursorData = null;
         this.sp.visible = true;
         this.sp.x = param1.currentTarget.x + 15;
         this.sp.y = param1.currentTarget.y + 15;
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@tips).split(",");
         this.levelTxt.text = String(_loc3_[param1.currentTarget.id]);
         this.bg.setSize(this.levelTxt.width + 5,this.levelTxt.height + 5);
         if(int(param1.currentTarget.id) % 2 == 0)
         {
            _loc4_ = new MouseCursorData();
            _loc4_.data = Vector.<BitmapData>([AssetManager.getImgData("copy_battle")]);
            Mouse.registerCursor("battle",_loc4_);
            Mouse.cursor = "battle";
         }
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         var currentDate:Date = null;
         var weekDay:Number = NaN;
         var xml:XML = null;
         var timeInterval:Array = null;
         var opemTimes:Array = null;
         var event:MouseEvent = param1;
         if(int(event.currentTarget.id) != this.curHero)
         {
            this.addHeroToTown(event.currentTarget.id);
         }
         dispatchEvent(new BaseEvent(ExpeditionWordMiddle.NAME,event.currentTarget));
         if(int(event.currentTarget.id) % 2 == 0)
         {
            currentDate = new Date(TimeManager.getInstance().getTime());
            weekDay = currentDate.getDay();
            if(weekDay == 0)
            {
               weekDay = 7;
            }
            xml = XmlManager.strongWorldXml.children()[0];
            timeInterval = String(xml.@openTime).split(",");
            opemTimes = this.getTime(timeInterval,weekDay);
            if(opemTimes.length != 0)
            {
               this.curId = int(event.currentTarget.id) / 2;
               AppFacade.instance.sendNotification(NoticeConst.CS_FORMATMONSTERINFO,this.curId);
            }
            else
            {
               PopUpCenter.alertWin(Globalization.getString("expeditionWorld.20"),null,function _check():void
               {
                  GameScene.closeScene(GameScene.EXPEDITIONWORD);
                  var _loc1_:* = GlobalDataManager.instance.heroInfo;
                  AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
               },true,true);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_JOINGOLDEXPEDITION);
         }
      }
      
      private function getTime(param1:Array, param2:int) : Array
      {
         var _loc5_:Array = null;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = String(param1[_loc4_]).split("|");
            if(int(_loc5_[0]) <= param2 && int(_loc5_[2]) >= param2)
            {
               if(param2 == int(_loc5_[2]) && int(_loc5_[0]) == param2)
               {
                  if(this.getTrue(_loc5_[1],_loc5_[3]) != 0)
                  {
                     _loc3_ = _loc5_;
                     break;
                  }
               }
               else
               {
                  if(!(param2 == int(_loc5_[2]) && int(_loc5_[0]) != param2))
                  {
                     _loc3_ = _loc5_;
                     break;
                  }
                  if(this.getTrue("000000",_loc5_[3]) != 0)
                  {
                     _loc3_ = _loc5_;
                     break;
                  }
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function getTrue(param1:String, param2:String) : Number
      {
         var _loc9_:String = null;
         var _loc10_:Date = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc3_:Date = new Date(TimeManager.getInstance().getTime());
         var _loc4_:String = String(param1 + "," + param2);
         var _loc5_:Array = _loc4_.split(",");
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc9_ = _loc5_[_loc7_];
            _loc10_ = new Date(TimeManager.getInstance().getTime());
            _loc10_.hours = parseInt(_loc9_.slice(0,2));
            _loc10_.minutes = parseInt(_loc9_.slice(2,4));
            _loc10_.seconds = parseInt(_loc9_.slice(4));
            _loc5_[_loc7_] = _loc10_;
            _loc7_++;
         }
         _loc6_ = length / 2;
         var _loc8_:int = 0;
         while(_loc8_ < length)
         {
            _loc11_ = Number(_loc5_[2 * _loc8_]);
            _loc12_ = Number(_loc5_[2 * _loc8_ + 1]);
            if(_loc11_ < _loc3_.time && _loc3_.time < _loc12_)
            {
               return (_loc12_ - _loc3_.time) / 1000;
            }
            _loc8_++;
         }
         return 0;
      }
      
      public function addHeroToTown(param1:int = 0) : Point
      {
         var _loc3_:MovieClip = null;
         this.stopHeader(this._headerMc);
         var _loc2_:Point = null;
         if(param1)
         {
            _loc3_ = this._listMC.getChildByName("boat" + param1.toString()) as MovieClip;
         }
         else
         {
            _loc3_ = this._listMC.getChildByName("boat0") as MovieClip;
         }
         this._headerMc.y = -30;
         _loc3_.addChild(this._headerMc);
         this.showMC1 = this._headerMc["worldHeroShow"] as MovieClip;
         this.showMC1.visible = true;
         this.showMC1.addFrameScript(this.showMC1.totalFrames - 1,this.onFrome);
         this.showMC1.play();
         return new Point(_loc3_.x,_loc3_.y);
      }
      
      public function onFrome() : void
      {
         if(this.showMC1)
         {
            this.showMC1.stop();
            this.showMC1.visible = false;
         }
         var _loc1_:MovieClip = this._headerMc["worldHeroPos"] as MovieClip;
         _loc1_.visible = true;
         _loc1_.gotoAndPlay(1);
      }
      
      public function getPoint(param1:int) : Point
      {
         var _loc3_:MovieClip = null;
         if(param1 >= 30)
         {
            param1 = 29;
         }
         if(param1)
         {
            _loc3_ = this._listMC.getChildByName("boat" + param1.toString()) as MovieClip;
         }
         else
         {
            _loc3_ = this._listMC.getChildByName("boat0") as MovieClip;
         }
         var _loc2_:Point = null;
         return new Point(_loc3_.x,_loc3_.y);
      }
      
      public function initHeaderMc() : void
      {
         if(this._headerMc)
         {
            this._headerMc.stop();
            this._headerMc.parent && this._headerMc.parent.removeChild(this._headerMc);
            this._headerMc = null;
         }
         var _loc1_:int = int(MainData.getInstance().userData.utid);
         this._headerMc = AssetManager.getMc("world.HeroHeader" + _loc1_);
         this._headerMc.mouseChildren = false;
         this._headerMc.mouseEnabled = false;
         this.stopHeader(this._headerMc);
      }
      
      public function clearMovie() : void
      {
         if(this._headerMc)
         {
            this._headerMc.stop();
            this._headerMc.parent && this._headerMc.parent.removeChild(this._headerMc);
            this._headerMc = null;
         }
         if(this._listMC)
         {
            this._listMC.stop();
            this._listMC.parent && this._listMC.parent.removeChild(this._listMC);
            this._listMC = null;
         }
      }
      
      private function stopHeader(param1:MovieClip) : void
      {
         param1.stop();
         param1["worldHeroShow"].stop();
         param1["worldHeroShow"].visible = false;
         param1["worldHeroHide"].stop();
         param1["worldHeroHide"].visible = false;
         param1["worldHeroPos"].stop();
         param1["worldHeroPos"].visible = false;
      }
   }
}

