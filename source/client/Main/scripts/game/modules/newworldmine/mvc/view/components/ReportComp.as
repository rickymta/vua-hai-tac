package game.modules.newworldmine.mvc.view.components
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.newworldmine.mvc.model.vo.ReportVO;
   import game.modules.newworldmine.mvc.view.utils.GL;
   import game.modules.newworldmine.mvc.view.utils.Texture;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   
   public class ReportComp extends UISprite
   {
      
      public static const EVENT_VIEW_PLAYBACK:String = "eventViewPlayback";
      
      public static const EVENT_VIEW_PLAYBACK_USER_INFO:String = "eventViewPlaybackUserInfo";
      
      private var _content:UISprite;
      
      private var _sc:ScrollPane;
      
      private var _max:int = 100;
      
      private var _npcAttackCDTitel:Label;
      
      private var _npcAttackCD:Label;
      
      private var _npcAttackName:Label;
      
      private var _npcAttackNameTitel:Label;
      
      private var _attackNow:Button;
      
      public function ReportComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin(Texture.TEXT_BG_9)) as UISkin;
         _loc1_.setSize(200,160);
         this._sc = addChild(new ScrollPane(190,144)) as ScrollPane;
         this._sc.x = 6;
         this._sc.y = 8;
         this._content = new UISprite();
         this._sc.addToPane(this._content);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.NEW_WORLD_MINE_BG)) as UISkin;
         _loc2_.setSize(200,80);
         _loc2_.y = 162;
         this._npcAttackCDTitel = addChild(new Label(StringUtil.substitute(GL.NEXT_ATTACK_NPC_CD,1),TextFormatLib.format_0xFFED89_12px)) as Label;
         this._npcAttackCD = addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._npcAttackCDTitel.x = 12;
         this._npcAttackCD.y = this._npcAttackCDTitel.y = 168;
         this._npcAttackNameTitel = addChild(new Label(StringUtil.substitute(GL.NEXT_ATTACK_NPC_NAME,1),TextFormatLib.format_0xFFED89_12px)) as Label;
         this._npcAttackName = addChild(new Label("",TextFormatLib.format_0xff0000_12px)) as Label;
         this._npcAttackNameTitel.x = 12;
         this._npcAttackName.y = this._npcAttackNameTitel.y = 186;
         this._attackNow = addChild(new Button(GL.ATTACK_NOW,null,80)) as Button;
         this._attackNow.x = 60;
         this._attackNow.y = 206;
         this._attackNow.name = NewWorldMineComp.BTN_NPC_ATTACK_NOW;
         this._attackNow.enabled = false;
      }
      
      public function setNpcAttack(param1:Array) : void
      {
         this._npcAttackCDTitel.text = String(param1[0]);
         this._npcAttackCD.x = this._npcAttackCDTitel.textWidth + 20;
         this._npcAttackNameTitel.text = String(param1[1]);
         this._npcAttackName.text = String(param1[2]);
         this._npcAttackName.x = this._npcAttackNameTitel.textWidth + 20;
      }
      
      public function resetNpcAttack() : void
      {
         this._attackNow.enabled = false;
      }
      
      public function setBatchReport(param1:Vector.<ReportVO>) : void
      {
         var _loc2_:* = 0;
         if(param1.length)
         {
            _loc2_ = int(param1.length - 1);
            while(_loc2_ > -1)
            {
               this.setReport(param1[_loc2_]);
               _loc2_--;
            }
         }
      }
      
      public function setReport(param1:ReportVO) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         _loc3_ = this._content.numChildren;
         if(_loc3_ > this._max * 2)
         {
            _loc4_ = int(_loc3_ - 1);
            while(_loc4_ > this._max)
            {
               this._content.removeChildAt(0);
               _loc4_--;
            }
            _loc3_ = this._content.numChildren;
            this._content.getChildAt(0).y = 0;
            _loc4_ = 1;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = this._content.getChildAt(_loc4_ - 1);
               this._content.getChildAt(_loc4_).y = _loc2_.y + _loc2_.height;
               _loc4_++;
            }
         }
         this._addReport(param1);
      }
      
      private function _addReport(param1:ReportVO) : void
      {
         var _loc5_:Sprite = null;
         var _loc2_:Sprite = this._content.addChild(new Sprite()) as Sprite;
         var _loc3_:Label = _loc2_.addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.htmlText = param1.content;
         _loc3_.wordWrap = true;
         _loc3_.width = 180;
         var _loc4_:int = this._content.numChildren;
         if(_loc4_ > 1)
         {
            _loc5_ = this._content.getChildAt(_loc4_ - 2) as Sprite;
            _loc2_.y = _loc5_.y + _loc5_.height;
         }
         this._sc.nowUpdateUI();
         this._sc.scrollTo(1);
      }
      
      public function get max() : int
      {
         return this._max;
      }
      
      public function set max(param1:int) : void
      {
         this._max = param1;
      }
      
      public function get npcAttackCD() : Label
      {
         return this._npcAttackCD;
      }
      
      public function get attackNow() : Button
      {
         return this._attackNow;
      }
   }
}

