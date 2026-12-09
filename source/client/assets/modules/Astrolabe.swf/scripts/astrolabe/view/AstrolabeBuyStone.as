package astrolabe.view
{
   import astrolabe.mediator.AstrolabeBuyStoneMediator;
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextureName;
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.NumberOfImageGenerater;
   
   public class AstrolabeBuyStone extends PopUpWindow
   {
      
      public static const NAME:String = "AstrolabeBuyStone";
      
      public static const BELLY_BTN:String = "bellyBTN";
      
      public static const GOLD_BTN:String = "goldBTN";
      
      public static const ADVANCE_BTN:String = "advanceBTN";
      
      public static const PLATINUM_BTN:String = "platinumBTN";
      
      private var _stoneNum:Label;
      
      private var _buys:Vector.<AstrolabeBuyStoneGroup>;
      
      private var _buyCount1:Label;
      
      private var _buyCount2:Label;
      
      public var buyCount3:Label;
      
      private var _openNum:int;
      
      private var _offset:Number = 0;
      
      public function AstrolabeBuyStone(param1:int)
      {
         this._openNum = param1;
         if(this._openNum == 4)
         {
            this._offset = 100;
         }
         var _loc2_:Number = 344 + this._offset;
         super(_loc2_,250);
         isLive = false;
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(TextureName.BUY_STONE_TITLE).bitmapData,-8);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG)) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 30;
         _loc2_.setSize(328 + this._offset,170);
         this._buys = new Vector.<AstrolabeBuyStoneGroup>(this._openNum,true);
         this._buys[0] = addChild(new AstrolabeBuyStoneGroup(TextureName.STONE_SMALL_ICON1,GL.BELLY_BUY,TextureName.BTN,BELLY_BTN,TextureName.BELLY)) as AstrolabeBuyStoneGroup;
         this._buys[0].x = 30;
         this._buys[1] = addChild(new AstrolabeBuyStoneGroup(TextureName.STONE_SMALL_ICON2,GL.GOLD_BUY,TextureName.BTN,GOLD_BTN,TextureName.GOLD)) as AstrolabeBuyStoneGroup;
         this._buys[1].x = 130;
         this._buys[2] = addChild(new AstrolabeBuyStoneGroup(TextureName.STONE_SMALL_ICON3,GL.ADVANCE_BUY,TextureName.BTN_RED,ADVANCE_BTN,TextureName.GOLD)) as AstrolabeBuyStoneGroup;
         this._buys[2].x = 230;
         if(this._openNum == 4)
         {
            this._buys[3] = addChild(new AstrolabeBuyStoneGroup(TextureName.STONE_SMALL_ICON4,GL.PLATINUM_BUY,TextureName.BTN_PURPLE,PLATINUM_BTN,TextureName.GOLD)) as AstrolabeBuyStoneGroup;
            this._buys[3].x = 330;
            this._buys[0].y = this._buys[1].y = this._buys[2].y = this._buys[3].y = 96;
         }
         else
         {
            this._buys[0].y = this._buys[1].y = this._buys[2].y = 96;
         }
         this._buyCount1 = addChild(new Label(StringUtil.substitute(Globalization.getString("Astrolabe.label.buycount1"),XmlManager.starstone.starstone.@dailyBelly),TextFormatLib.format_0xffb932_12px_verdana_center)) as Label;
         this._buyCount1.x = 100 + this._offset / 2;
         this._buyCount1.y = 200;
         this._buyCount2 = addChild(new Label(Globalization.getString("Astrolabe.label.buycount2"),TextFormatLib.format_0xffb932_12px_verdana_center)) as Label;
         this._buyCount2.x = 100 + this._offset / 2;
         this._buyCount2.y = 223;
         this.buyCount3 = addChild(new Label("",TextFormatLib.format_0xfff5ce_12px)) as Label;
         this.buyCount3.x = 210 + this._offset / 2;
         this.buyCount3.y = 223;
         AppFacade.instance.registerMediator(new AstrolabeBuyStoneMediator(AstrolabeBuyStoneMediator.NAME,this));
      }
      
      public function setBuyNum(param1:Array) : void
      {
         var _loc2_:* = int(this._openNum - 1);
         while(_loc2_ > -1)
         {
            this._buys[_loc2_].setNum(param1[_loc2_][0],param1[_loc2_][1]);
            _loc2_--;
         }
      }
      
      public function setBuyTip(param1:int, param2:int, param3:int, param4:int = 0) : void
      {
         var type:int = param1;
         var cost:int = param2;
         var stone:int = param3;
         var remain:int = param4;
         switch(type)
         {
            case 0:
               if(remain)
               {
                  this._buys[type].setToolTip(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_A),remain,cost,stone),UISprite.CENTER_MIDDLE);
               }
               else
               {
                  (this._buys[type].getChildAt(0) as Button).enabled = false;
                  this._buys[type].setToolTip(Globalization.getString(GL.BUY_STONE_TIP_B),UISprite.CENTER_MIDDLE);
               }
               this.buyCount3.text = remain + "/" + XmlManager.topLimit.elements().(@id == 6)[0].@topLimit;
               break;
            case 1:
               if(remain)
               {
                  this._buys[type].setToolTip(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_C),remain,stone),UISprite.CENTER_MIDDLE);
               }
               else
               {
                  this._buys[type].setToolTip(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_D),cost,stone),UISprite.CENTER_MIDDLE);
               }
               break;
            case 2:
            case 3:
               if(this._openNum == 3 && type == 3)
               {
                  return;
               }
               this._buys[type].setToolTip(StringUtil.substitute(Globalization.getString(GL.BUY_STONE_TIP_D),cost,stone),UISprite.CENTER_MIDDLE);
         }
      }
      
      public function setStoneNum(param1:int, param2:int = 0) : void
      {
         var _removeTC:Function;
         var num:Bitmap = null;
         var stoneNum:int = param1;
         var play:int = param2;
         if(play)
         {
            _removeTC = function():void
            {
               if(Boolean(num) && Boolean(num.parent))
               {
                  removeChild(num);
               }
            };
            num = addChild(new Bitmap(NumberOfImageGenerater.generate(play,NumberOfImageGenerater.TYPE_LU,0,true))) as Bitmap;
            num.x = 130;
            num.y = 40;
            TweenLite.to(num,1,{
               "y":"-100",
               "delay":0.4,
               "alpha":0,
               "onComplete":_removeTC
            });
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(AstrolabeBuyStoneMediator.NAME);
         super.dispose();
      }
   }
}

