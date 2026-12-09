package game.modules.newworldmine.mvc.view.components
{
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.newworldmine.mvc.model.vo.MineVO;
   import game.modules.newworldmine.mvc.view.utils.GL;
   import game.modules.newworldmine.mvc.view.utils.Texture;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.window.PopUpWindow;
   import util.TextStyle;
   import util.ViewUtilities;
   
   public class MineInfoComp extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.newworldmine.view.components.MineInfoComp";
      
      private var _texts:Vector.<TitleInfo>;
      
      private var _giveUp:Button;
      
      private var _occupation:Button;
      
      private var _plunder:UISprite;
      
      public function MineInfoComp()
      {
         super(268,330);
         isLive = true;
         var _loc1_:int = 5;
         this._texts = new Vector.<TitleInfo>(_loc1_,true);
         var _loc2_:Array = [GL.OUTPUT,GL.OCCUPATION_CD,GL.GUILD,GL.OCCUPANT,GL.PROTECTION_CD];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            if(_loc3_ == 4)
            {
               this._texts[_loc3_] = addChild(new TitleInfo(null,TextFormatLib.format_0x00a8ff_12px)) as TitleInfo;
            }
            else
            {
               this._texts[_loc3_] = addChild(new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px)) as TitleInfo;
            }
            this._texts[_loc3_].x = 5;
            this._texts[_loc3_].y = 40 + _loc3_ * 35;
            this._texts[_loc3_].titleText = _loc2_[_loc3_];
            this._texts[_loc3_].infoW = 250;
            this._texts[_loc3_].contentTextCSS = TextStyle.LINK_CSS;
            _loc3_++;
         }
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.TEXT_BG)) as UISkin;
         _loc4_.setSize(267,65);
         _loc4_.y = this._texts[4].y + 35;
         var _loc5_:TextField = addChild(new TextField()) as TextField;
         _loc5_.x = _loc4_.x;
         _loc5_.y = _loc4_.y + 4;
         _loc5_.filters = [new GlowFilter(2565927,1,2,2,10)];
         _loc5_.multiline = true;
         _loc5_.wordWrap = true;
         _loc5_.selectable = false;
         _loc5_.mouseWheelEnabled = false;
         var _loc6_:StyleSheet = new StyleSheet();
         _loc6_.parseCSS("p{color:#fff5ce;}");
         _loc5_.styleSheet = _loc6_;
         _loc5_.htmlText = GL.INFO;
         _loc5_.width = 267;
         this._occupation = addChild(new Button(GL.OCCUPATION,null,80)) as Button;
         this._occupation.x = 15;
         this._occupation.name = NewWorldMineComp.BTN_OCCUPATION;
         this._occupation.enabled = false;
         this._giveUp = addChild(new Button(GL.GIVE_UP,null,80)) as Button;
         this._giveUp.x = 95;
         this._giveUp.name = NewWorldMineComp.BTN_GIVE_UP;
         this._giveUp.enabled = false;
         var _loc7_:Button = addChild(new Button(GL.CLOSE,null,80)) as Button;
         _loc7_.x = 175;
         _loc7_.name = NewWorldMineComp.BTN_INFO_CLOSE;
         this._occupation.y = this._giveUp.y = _loc7_.y = 285;
         this._plunder = addChild(new UISprite()) as UISprite;
         this._plunder.x = 210;
         this._plunder.y = 50;
         ViewUtilities.convertButtonMode(this._plunder);
         this._plunder.name = NewWorldMineComp.BTN_PLUNDER;
         this._plunder.visible = false;
         this._plunder.addChild(AssetManager.getObject(Texture.BTN_PLUNDER) as DisplayObject);
      }
      
      public function setInfo(param1:MineVO) : void
      {
         title = param1.name;
         this.setText(0,param1.output);
         this.setText(2,param1.occupantGuildName);
         this.setText(3,param1.occupantName);
         if(param1.occupantIsSelf)
         {
            this._occupation.enabled = false;
            this._giveUp.enabled = true;
         }
         else
         {
            this._occupation.enabled = true;
            this._giveUp.enabled = false;
         }
         if(param1.isNPC)
         {
            this._plunder.visible = true;
         }
         else
         {
            this._plunder.visible = false;
         }
      }
      
      public function setText(param1:int, param2:String) : void
      {
         this._texts[param1].contentHtmlText = param2;
      }
      
      public function get giveUp() : Button
      {
         return this._giveUp;
      }
      
      public function get occupation() : Button
      {
         return this._occupation;
      }
      
      public function get plunder() : UISprite
      {
         return this._plunder;
      }
   }
}

