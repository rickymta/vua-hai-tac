package game.modules.user.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.spirit.SpiritData;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   
   public class SpiritSkillSlot extends UISprite
   {
      
      public static var LOCK:int = 1;
      
      public static var CLOSE:int = 2;
      
      public var demonBtn:ImgButton;
      
      public var bj:UISkin;
      
      public var overbg:UISkin;
      
      public var _skill:SpiritData;
      
      private var heroSkillTip:SpiritPetSkillToolTip;
      
      private var _isNature:Boolean;
      
      private var _isShow:Boolean;
      
      public function SpiritSkillSlot(param1:UISkin = null)
      {
         super();
         this._isNature = true;
         this.demonBtn = new ImgButton(UIManager.getMultiUISkin("demon_Btn"));
         this.demonBtn.setSize(50,50);
         this.demonBtn.x = -20;
         this.addChild(this.demonBtn);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.heroSkillTip && this.heroSkillTip.parent && this.heroSkillTip.parent.removeChild(this.heroSkillTip);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:HeroNatureSkillSlot = param1.currentTarget as HeroNatureSkillSlot;
         this.heroSkillTip = this.heroSkillTip || new SpiritPetSkillToolTip(null);
         this.heroSkillTip.isNature = this._isNature;
         var _loc3_:Point = this.getPoint(this,new Point(this.x + this.width,this.y));
         this.heroSkillTip.x = _loc3_.x;
         this.heroSkillTip.y = _loc3_.y;
         this.heroSkillTip.show(this._skill);
         this.heroSkillTip.parent || Core.stg.addChild(this.heroSkillTip);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.heroSkillTip && this.heroSkillTip.parent && this.heroSkillTip.parent.removeChild(this.heroSkillTip);
      }
      
      public function getPoint(param1:Sprite, param2:Point) : Point
      {
         return param1.parent.localToGlobal(param2);
      }
      
      public function setData(param1:SpiritData, param2:Boolean = true) : void
      {
         this._skill = null;
         this._isShow = param2;
         if(!param1)
         {
            removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            return;
         }
         this._skill = param1;
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      public function setState(param1:int = 0) : void
      {
         this.bj && this.bj.parent && removeChild(this.bj);
         this.bj && this.bj.dispose();
         this.bj = null;
         if(param1 == LOCK)
         {
            this.bj = UIManager.getUISkin("lock_1");
            this.bj.x = 2;
            this.bj.y = 2;
            addChild(this.bj);
            unSetToolTip();
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            buttonMode = true;
         }
         else if(param1 == CLOSE)
         {
            buttonMode = false;
            this.bj = UIManager.getUISkin("pet_skill_close");
            addChild(this.bj);
            setToolTip(Globalization.getString("pet.68"));
            removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
         else
         {
            buttonMode = true;
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
   }
}

