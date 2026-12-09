package game.modules.groupwar.warinfo.view.components
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.warinfo.model.vo.ClearingVO;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ClearingComp extends UISprite
   {
      
      private var _bgPane:Bitmap;
      
      private var _mainContainer:Sprite;
      
      private var _logo:MovieClip;
      
      private var _logoName:UISkin;
      
      private var _logoContainer:Sprite;
      
      private var _endInfoContainer:Sprite;
      
      private var _endEffet:MovieClip;
      
      private var _endItemLabel1:Label;
      
      private var _endItemLabel2:Label;
      
      private var _endItemLabel3:Label;
      
      private var _endItemLabel4:Label;
      
      private var _endItemLabel5:Label;
      
      private var _endItemLabel6:Label;
      
      private var _endItemLabel7:Label;
      
      private var _goodsSlot:Slot;
      
      private var _endItemLabel8:Label;
      
      private var _confirmBtn:Button;
      
      public function ClearingComp(param1:int = 0)
      {
         var bg:UISkin;
         var endItem1:UISkin;
         var endItem2:UISkin;
         var endItem3:UISkin;
         var endItem4:UISkin;
         var honourLogo:UISkin;
         var endItem5:UISkin;
         var endItem7:UISkin;
         var endItem6:UISkin = null;
         var site:int = param1;
         super();
         this._bgPane = new Bitmap(new BitmapData(1,1,false,0));
         this._bgPane.width = Core.stgW;
         this._bgPane.height = Core.stgH;
         this._bgPane.alpha = 0.3;
         this.addChild(this._bgPane);
         this._mainContainer = new Sprite();
         this._mainContainer.x = Core.stgW;
         this._mainContainer.y = Core.stgH - ClearingHalfComp.HEIGHT >> 1;
         this.addChild(this._mainContainer);
         bg = UIManager.getUISkin("pirateEndBg");
         bg.y = 28;
         this._mainContainer.addChildAt(bg,0);
         this._logoContainer = new Sprite();
         this._logoContainer.x = 160;
         this._logoContainer.y = 93;
         this._logoContainer.scaleX = 3;
         this._logoContainer.scaleY = 3;
         this._logoContainer.alpha = 0;
         this._endInfoContainer = new Sprite();
         this._endInfoContainer.x = 500;
         this._endInfoContainer.y = 160;
         endItem1 = UIManager.getUISkin("pirateEnd1");
         endItem1.x = -190;
         endItem1.y = -80;
         this._endInfoContainer.addChild(endItem1);
         this._endItemLabel1 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel1.x = -88;
         this._endItemLabel1.y = -85;
         this._endInfoContainer.addChild(this._endItemLabel1);
         endItem2 = UIManager.getUISkin("pirateEnd2");
         endItem2.x = -212;
         endItem2.y = -40;
         this._endInfoContainer.addChild(endItem2);
         this._endItemLabel2 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel2.x = -109;
         this._endItemLabel2.y = -45;
         this._endInfoContainer.addChild(this._endItemLabel2);
         endItem3 = UIManager.getUISkin("pirateEnd3");
         endItem3.x = -240;
         endItem3.y = 0;
         this._endInfoContainer.addChild(endItem3);
         this._endItemLabel3 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel3.x = -140;
         this._endItemLabel3.y = -5;
         this._endInfoContainer.addChild(this._endItemLabel3);
         endItem4 = UIManager.getUISkin("pirateEnd4");
         endItem4.x = -272;
         endItem4.y = 40;
         this._endInfoContainer.addChild(endItem4);
         this._endItemLabel4 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel4.x = -160;
         this._endItemLabel4.y = 35;
         this._endInfoContainer.addChild(this._endItemLabel4);
         honourLogo = UIManager.getUISkin("GroupWarHonorIcon");
         honourLogo.x = 76;
         honourLogo.y = -84;
         this._endInfoContainer.addChild(honourLogo);
         endItem5 = UIManager.getUISkin("GroupWarGetHonor");
         endItem5.x = 118;
         endItem5.y = -75;
         this._endInfoContainer.addChild(endItem5);
         this._endItemLabel5 = new Label("",TextFormatLib.format_0xFDE0FF_20px,[FilterLib.glow_0xE000A9]);
         this._endItemLabel5.x = 190;
         this._endItemLabel5.y = -80;
         this._endInfoContainer.addChild(this._endItemLabel5);
         endItem6 = UIManager.getUISkin("GroupWarGetBelly");
         endItem6.x = 96;
         endItem6.y = -37;
         this._endInfoContainer.addChild(endItem6);
         this._endItemLabel6 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel6.x = 166;
         this._endItemLabel6.y = -42;
         this._endInfoContainer.addChild(this._endItemLabel6);
         endItem7 = UIManager.getUISkin("GroupWarGetPrestige");
         endItem7.x = 70;
         endItem7.y = 0;
         this._endInfoContainer.addChild(endItem7);
         this._endItemLabel7 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel7.x = 142;
         this._endItemLabel7.y = -5;
         this._endInfoContainer.addChild(this._endItemLabel7);
         this._confirmBtn = new Button(Globalization.queding,null,70);
         this._confirmBtn.x = ClearingHalfComp.WIDTH - this._confirmBtn.x >> 1;
         this._confirmBtn.x -= 25;
         this._confirmBtn.y = 234;
         this._mainContainer.addChild(this._confirmBtn);
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onClickBtn);
         try
         {
            this._endEffet = AssetManager.getMc(TextureName.FIREWORKS);
         }
         catch(e:Error)
         {
            trace(e);
         }
         if(this._endEffet)
         {
            this._endEffet.x = ClearingHalfComp.WIDTH - this._endEffet.width >> 1;
            this._endEffet.x += this._endEffet.width / 2;
            this._mainContainer.addChild(this._endEffet);
            this._endEffet.gotoAndStop(1);
         }
         this._endInfoContainer.scaleX = 3;
         this._endInfoContainer.scaleY = 3;
         this._endInfoContainer.alpha = 0;
      }
      
      private function onClickBtn(param1:MouseEvent) : void
      {
         this.parent && this.parent.removeChild(this);
         this.dispose();
         AppFacade.instance.sendNotification(NoticeConst.GROUP_WAR_QUIT);
      }
      
      public function showBg(param1:ClearingVO) : void
      {
         var _loc2_:UISkin = null;
         var _loc4_:int = 0;
         var _loc5_:UISkin = null;
         var _loc6_:int = 0;
         var _loc7_:Slot = null;
         var _loc8_:SlotTemplete = null;
         var _loc9_:Label = null;
         if(param1 == null)
         {
            return;
         }
         if(param1.isGroupA)
         {
            this._endItemLabel1.text = String(param1.resource1);
            this._logo = AssetManager.getMc(TextureName.GROUP_A_ICON);
         }
         else
         {
            this._endItemLabel1.text = String(param1.resource2);
            this._logo = AssetManager.getMc(TextureName.GROUP_B_ICON);
         }
         if(param1.isAttack)
         {
            this._logoName = UIManager.getUISkin(TextureName.ATTACK_TITLE);
            this._logoName.x = -20;
            this._logoName.y = 40;
         }
         else
         {
            this._logoName = UIManager.getUISkin(TextureName.DEFENCE_TITLE);
            this._logoName.x = -25;
            this._logoName.y = 40;
         }
         this._logo.stop();
         this._logoContainer.addChild(this._logoName);
         this._logoContainer.addChild(this._logo);
         if(param1.state == 0)
         {
            _loc2_ = UIManager.getUISkin("pirateBattleDogfall");
         }
         else if(param1.state == 1)
         {
            _loc2_ = UIManager.getUISkin("pirateBattleWin");
         }
         else if(param1.state == 2)
         {
            _loc2_ = UIManager.getUISkin("pirateBattleFailed");
         }
         _loc2_.x = ClearingHalfComp.WIDTH - _loc2_.width >> 1;
         this._mainContainer.addChild(_loc2_);
         this._endItemLabel2.text = String(param1.rank);
         this._endItemLabel3.text = String(param1.score);
         this._endItemLabel4.text = String(param1.killNum);
         this._endItemLabel5.text = String(param1.honour);
         this._endItemLabel6.text = String(param1.belly);
         this._endItemLabel7.text = String(param1.prestige);
         if(Boolean(param1.items) && param1.items.length != 0)
         {
            _loc4_ = int(param1.items.length);
            _loc5_ = UIManager.getUISkin("GroupWarGetGoods");
            _loc5_.x = 42;
            _loc5_.y = 40;
            this._endInfoContainer.addChild(_loc5_);
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc7_ = new Slot();
               _loc7_.x = 120 + 100 * _loc6_;
               _loc7_.y = 35;
               _loc8_ = new SlotTemplete();
               _loc8_.tempID = param1.items[_loc6_][0];
               _loc7_.setItem(_loc8_,false,false,false,false);
               this._endInfoContainer.addChild(_loc7_);
               _loc9_ = new Label(StringUtil.substitute("X{0}",param1.items[_loc6_][1]),TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
               _loc9_.x = 177 + 100 * _loc6_;
               _loc9_.y = 62;
               this._endInfoContainer.addChild(_loc9_);
               _loc6_++;
            }
         }
         var _loc3_:Number = Core.stgW - ClearingHalfComp.WIDTH >> 1;
         TweenLite.to(this._mainContainer,0.2,{
            "x":_loc3_,
            "onComplete":this.showResult
         });
      }
      
      private function showResult() : void
      {
         this._mainContainer.addChild(this._endInfoContainer);
         if(this._endEffet)
         {
            TweenLite.to(this._endEffet,this._endEffet.totalFrames / Core.stg.frameRate,{
               "delay":0.2,
               "frame":this._endEffet.totalFrames,
               "onComplete":function():void
               {
                  _endEffet.parent && _endEffet.parent.removeChild(_endEffet);
                  _endEffet = null;
               }
            });
         }
         TweenLite.to(this._endInfoContainer,0.2,{
            "delay":0.05,
            "scaleX":1,
            "scaleY":1,
            "alpha":1
         });
         this._mainContainer.addChild(this._logoContainer);
         this._logo.play();
         TweenLite.to(this._logoContainer,0.2,{
            "delay":0.05,
            "scaleX":1,
            "scaleY":1,
            "alpha":1
         });
      }
      
      public function stageResize() : void
      {
         this._bgPane.width = Core.stgW;
         this._bgPane.height = Core.stgH;
         this._mainContainer.x = Core.stgW - ClearingHalfComp.WIDTH >> 1;
         this._mainContainer.y = Core.stgH - ClearingHalfComp.HEIGHT >> 1;
      }
   }
}

