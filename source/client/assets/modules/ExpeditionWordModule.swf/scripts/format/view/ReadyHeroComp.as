package format.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ReadyHeroComp extends UISprite
   {
      
      public static const CHANGEHEROEVENT:String = "CHANGEHEROEVENT";
      
      public static const CHANGAUTOFORMATION:String = "CHANGAUTOFORMATION";
      
      public static const DELCHANGAUTOFORMATION:String = "DELCHANGAUTOFORMATION";
      
      private var _slots:Vector.<ReadySlot>;
      
      private var _readyState:Label;
      
      public var _btnFormation:Button;
      
      private var _changeHero:Button;
      
      public var _changeFormation:Button;
      
      public var _delFormation:Button;
      
      public var auto_formation:Object;
      
      public function ReadyHeroComp()
      {
         var _loc2_:UISkin = null;
         var _loc3_:Label = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         super();
         var _loc1_:Number = 160;
         _loc4_ = 265;
         _loc6_ = 295;
         _loc5_ = 5;
         _loc7_ = 50;
         _loc8_ = 25;
         this._readyState = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._readyState.x = 0;
         this._readyState.autoSize = TextFieldAutoSize.CENTER;
         this._readyState.width = _loc1_;
         _loc2_ = addChild(UIManager.getUISkin("text_bg_6")) as UISkin;
         _loc3_ = addChild(new Label(Globalization.getString("expeditionWorld.57"),TextFormatLib.format_0xFFFFFF_12px)) as Label;
         addChild(this._readyState);
         this._readyState.y = _loc4_;
         this._readyState.htmlText = Globalization.getString("expeditionWorld.56");
         _loc2_.setSize(_loc1_,_loc6_);
         _loc3_.x = 0;
         _loc3_.y = 2;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = _loc1_;
         var _loc9_:UISkin = addChildAt(UIManager.getUISkin("BloodyBattleLeader"),1) as UISkin;
         _loc9_.x = 2;
         _loc9_.y = 2;
         var _loc10_:UISkin = addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc10_.setSize(_loc1_,2);
         _loc10_.y = 24;
         this._slots = new Vector.<ReadySlot>(_loc5_,true);
         var _loc11_:int = 0;
         while(_loc11_ < _loc5_)
         {
            this._slots[_loc11_] = addChild(new ReadySlot()) as ReadySlot;
            this._slots[_loc11_].setSize(50,50);
            this._slots[_loc11_].x = 20 + (this._slots[_loc11_].width + 20) * (_loc11_ % 2);
            this._slots[_loc11_].y = _loc7_ + (this._slots[_loc11_].height + _loc8_) * int(_loc11_ / 2);
            this._slots[_loc11_].slotbg.alpha = 1;
            _loc11_++;
         }
         this._btnFormation = new Button(Globalization.getString("expeditionWorld.58"),null,70,UIManager.getMultiUISkin("button_big"));
         this._btnFormation.x = 10;
         this._btnFormation.y = 310;
         addChild(this._btnFormation);
         this._btnFormation.setToolTip(Globalization.getString("expeditionWorld.129"));
         this._btnFormation.addEventListener(MouseEvent.CLICK,this.btnFormationHandler);
         this._changeFormation = new Button(Globalization.getString("expeditionWorld.116"),null,80,UIManager.getMultiUISkin("button_big"));
         this._changeFormation.x = 90;
         this._changeFormation.y = 310;
         addChild(this._changeFormation);
         this._changeFormation.setToolTip(Globalization.getString("expeditionWorld.130"));
         this._changeFormation.addEventListener(MouseEvent.CLICK,this.changeFormationHandler);
         this._delFormation = new Button(Globalization.getString("expeditionWorld.117"),null,80,UIManager.getMultiUISkin("button_big"));
         this._delFormation.x = 90;
         this._delFormation.y = 310;
         this._delFormation.visible = false;
         addChild(this._delFormation);
         this._delFormation.addEventListener(MouseEvent.CLICK,this.delFormationHandler);
         this._changeHero = new Button(Globalization.getString("expeditionWorld.59"),null,70,UIManager.getMultiUISkin("button_big"));
         this._changeHero.x = 10;
         this._changeHero.y = 310;
         this._changeHero.visible = false;
         addChild(this._changeHero);
         this._changeHero.addEventListener(MouseEvent.CLICK,this.changeHeroHandler);
      }
      
      private function changeHeroHandler(param1:MouseEvent) : void
      {
         this._changeHero.visible = false;
         this._btnFormation.visible = true;
         this._changeFormation.enabled = true;
         this._delFormation.enabled = true;
         dispatchEvent(new Event(CHANGEHEROEVENT));
      }
      
      private function delFormationHandler(param1:MouseEvent) : void
      {
         this._changeFormation.visible = true;
         this._delFormation.visible = false;
         this._btnFormation.enabled = true;
         this._changeHero.enabled = true;
         dispatchEvent(new Event(DELCHANGAUTOFORMATION));
      }
      
      private function changeFormationHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:HeroDetailData = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            if(this.auto_formation[_loc3_])
            {
               _loc2_++;
            }
            _loc3_++;
         }
         if(_loc2_ == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.118"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            if(this.auto_formation[_loc3_])
            {
               _loc4_ = uint(this.auto_formation[_loc3_]);
               _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc4_);
               if(_loc4_ != 0 && !_loc5_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("expeditionWorld.131"),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
            }
            _loc3_++;
         }
         this._changeFormation.visible = false;
         this._delFormation.visible = true;
         this._btnFormation.enabled = false;
         this._changeHero.enabled = false;
         dispatchEvent(new Event(CHANGAUTOFORMATION));
      }
      
      public function changeFormation() : void
      {
         if(this.hasHero() > 4)
         {
            if(this.isHasRole())
            {
               this._changeFormation.visible = false;
               this._delFormation.visible = true;
               AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORDFORMAT,this._slots);
            }
            else
            {
               this._changeFormation.visible = true;
               this._delFormation.visible = false;
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.60"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            this._changeFormation.visible = true;
            this._delFormation.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.61"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function btnFormationHandler(param1:MouseEvent) : void
      {
         if(this.hasHero() > 4)
         {
            if(this.isHasRole())
            {
               this._changeHero.visible = true;
               this._btnFormation.visible = false;
               this._changeFormation.enabled = false;
               this._delFormation.enabled = false;
               AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORDFORMAT,this._slots);
            }
            else
            {
               this._changeHero.visible = false;
               this._btnFormation.visible = true;
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.60"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            this._changeHero.visible = false;
            this._btnFormation.visible = true;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.61"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function isHasRole() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         while(_loc2_ < this._slots.length)
         {
            _loc3_ = int(this._slots[_loc2_].hero.htid);
            if(_loc3_ >= 11001 && _loc3_ <= 11006)
            {
               _loc1_ = true;
               break;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function hasHero() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._slots.length)
         {
            if(this._slots[_loc2_].hero)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function setDragable(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._slots.length)
         {
            this._slots[_loc2_].dragable = param1;
            _loc2_++;
         }
      }
      
      public function updateReadyHero(param1:Vector.<HeroDetailData>, param2:Boolean = false) : void
      {
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         if(param1)
         {
            _loc4_ = int(param1.length);
            _loc3_ = int(this._slots.length - 1);
            while(_loc3_ > -1)
            {
               if(param2)
               {
                  if(_loc3_ < _loc4_)
                  {
                     if(param1[_loc3_])
                     {
                        if(int(param1[_loc3_].htid) >= 11001 && int(param1[_loc3_].htid) <= 11006)
                        {
                           this._slots[_loc3_].setItem(param1[_loc3_],false,true,false);
                           this._slots[_loc3_].dragable = false;
                        }
                        else
                        {
                           this._slots[_loc3_].setItem(param1[_loc3_],true,true,true);
                        }
                     }
                  }
                  else
                  {
                     this._slots[_loc3_].clearInfo();
                  }
               }
               else
               {
                  this._slots[_loc3_].dragable = false;
               }
               _loc3_--;
            }
         }
         else
         {
            _loc3_ = int(this._slots.length - 1);
            while(_loc3_ > -1)
            {
               this._slots[_loc3_].dragable = true;
               _loc3_--;
            }
            this._readyState.htmlText = Globalization.getString("expeditionWorld.56");
         }
      }
      
      public function get slots() : Vector.<ReadySlot>
      {
         return this._slots;
      }
   }
}

