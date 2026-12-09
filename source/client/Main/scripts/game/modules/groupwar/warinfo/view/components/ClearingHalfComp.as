package game.modules.groupwar.warinfo.view.components
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.groupwar.GroupWarData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.groupwar.utils.GL;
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
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ClearingHalfComp extends UISprite
   {
      
      public static const WIDTH:int = 1000;
      
      public static const HEIGHT:int = 247;
      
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
      
      private var _confirmBtn:Button;
      
      private var _tipsLabel:Label;
      
      public function ClearingHalfComp()
      {
         var title:UISkin;
         var bg:UISkin;
         var endItem1:UISkin;
         var endItem2:UISkin;
         var endItem3:UISkin;
         var endItem4:UISkin;
         var groupXml:XML;
         var restTime:int;
         super();
         this._bgPane = new Bitmap(new BitmapData(1,1,false,0));
         this._bgPane.width = Core.stgW;
         this._bgPane.height = Core.stgH;
         this._bgPane.alpha = 0.3;
         this.addChild(this._bgPane);
         this._mainContainer = new Sprite();
         this._mainContainer.x = Core.stgW;
         this._mainContainer.y = Core.stgH - HEIGHT >> 1;
         this.addChild(this._mainContainer);
         title = UIManager.getUISkin("pirateBattleFisrtEnd");
         title.x = WIDTH - title.width >> 1;
         this._mainContainer.addChild(title);
         bg = UIManager.getUISkin("pirateEndBg");
         bg.y = title.height / 2;
         this._mainContainer.addChildAt(bg,0);
         this._logoContainer = new Sprite();
         this._logoContainer.x = 360;
         this._logoContainer.y = 144;
         this._logoContainer.scaleX = 3;
         this._logoContainer.scaleY = 3;
         this._logoContainer.alpha = 0;
         this._endInfoContainer = new Sprite();
         this._endInfoContainer.x = 510;
         this._endInfoContainer.y = 148;
         endItem1 = UIManager.getUISkin("pirateEnd5");
         endItem1.x = -80;
         endItem1.y = -70;
         this._endInfoContainer.addChild(endItem1);
         this._endItemLabel1 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel1.y = -75;
         this._endInfoContainer.addChild(this._endItemLabel1);
         endItem2 = UIManager.getUISkin("pirateEnd6");
         endItem2.x = -80;
         endItem2.y = -30;
         this._endInfoContainer.addChild(endItem2);
         this._endItemLabel2 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel2.y = -35;
         this._endInfoContainer.addChild(this._endItemLabel2);
         endItem3 = UIManager.getUISkin("pirateEnd7");
         endItem3.x = -80;
         endItem3.y = 12;
         this._endInfoContainer.addChild(endItem3);
         this._endItemLabel3 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel3.y = 7;
         this._endInfoContainer.addChild(this._endItemLabel3);
         endItem4 = UIManager.getUISkin("pirateEnd8");
         endItem4.x = -80;
         endItem4.y = 50;
         this._endInfoContainer.addChild(endItem4);
         this._endItemLabel4 = new Label("",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._endItemLabel4.y = 45;
         this._endInfoContainer.addChild(this._endItemLabel4);
         this._confirmBtn = new Button(Globalization.queding,null,70);
         this._confirmBtn.x = WIDTH - this._confirmBtn.x >> 1;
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
         groupXml = XmlManager.getXml("group_battle").children()[0];
         restTime = int(groupXml.@restTime) / 60;
         this._tipsLabel = new Label(StringUtil.substitute(Globalization.getString(GL.CLEARING_HALF),restTime),TextFormatLib.format_0x00FF00_16px);
         this._tipsLabel.x = WIDTH - this._tipsLabel.width >> 1;
         this._tipsLabel.y = HEIGHT + 30;
         this._mainContainer.addChild(this._tipsLabel);
      }
      
      private function onClickBtn(param1:MouseEvent) : void
      {
         this.parent && this.parent.removeChild(this);
         this.dispose();
         GroupWarData.auto = false;
         AppFacade.instance.sendNotification(NoticeConst.GROUP_WAR_QUIT);
      }
      
      public function showBg(param1:ClearingVO) : void
      {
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
         this._logoContainer.addChild(this._logo);
         this._logoContainer.addChild(this._logoName);
         this._endItemLabel2.text = String(param1.rank);
         this._endItemLabel3.text = String(param1.score);
         this._endItemLabel4.text = String(param1.killNum);
         var _loc2_:Number = Core.stgW - WIDTH >> 1;
         TweenLite.to(this._mainContainer,0.2,{
            "x":_loc2_,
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
         this._mainContainer.x = Core.stgW - WIDTH >> 1;
         this._mainContainer.y = Core.stgH - HEIGHT >> 1;
      }
   }
}

