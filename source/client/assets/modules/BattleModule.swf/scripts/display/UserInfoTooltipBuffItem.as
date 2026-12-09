package display
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class UserInfoTooltipBuffItem extends ItemRender
   {
      
      private static var dif:Dictionary;
      
      private var buffid:int;
      
      private var iconParent:Sprite;
      
      private var icon:Object;
      
      private var label:Label;
      
      private var line:UISkin;
      
      private var buff:Buff;
      
      public function UserInfoTooltipBuffItem()
      {
         super();
         if(dif == null)
         {
            dif = new Dictionary();
            dif["beffect_25"] = new Point(0,-10);
         }
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.iconParent.y = 2;
         this.line = addChild(UIManager.getUISkin("line2")) as UISkin;
         this.line.setSize(220,2);
         this.line.x = 2;
         this.icon = null;
         this.label = addChild(new Label("",TextFormatLib.whiteLeading_12px)) as Label;
         this.label.x = 45;
         this.label.y = 7;
         this.label.wordWrap = true;
         this.label.width = 180;
         this.label.height = 40;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         this.buffid = param1 as int;
         this.clearBuff();
         this.buff = new Buff(this.buffid);
         this.iconParent.addChild(this.buff);
         RenderManager.instance.addToRenderList(this.buff);
         var _loc3_:Rectangle = this.buff.getRectangle();
         this.buff.x = -_loc3_.x;
         this.buff.y = -_loc3_.y;
         this.buff.x += 40 - _loc3_.width >> 1;
         this.buff.y += 40 - _loc3_.height >> 1;
         this.buff.x += 3;
         var _loc4_:* = dif[SkillAndBuffXMLManager.indexBuffClassName(this.buffid)];
         if(_loc4_)
         {
            this.buff.x += _loc4_.x;
            this.buff.y += _loc4_.y;
         }
         this.label.text = SkillAndBuffXMLManager.indexBuffDes(this.buffid);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.clearBuff();
      }
      
      private function clearBuff() : void
      {
         if(this.buff)
         {
            RenderManager.instance.removeFromRenderList(this.buff);
            this.buff.dispose();
            this.buff.parent && this.buff.parent.removeChild(this.buff);
         }
         this.buff = null;
      }
   }
}

